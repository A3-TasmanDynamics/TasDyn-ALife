/*
    ALife_fnc_house (server; the modes marked * are called by the client,
    through ALife_fnc_houseRequest)

    Houses (config\CfgHouses.hpp): any listed Altis building a civilian buys
    with Windows. Owners and key holders lock / unlock it, use its storage
    (a container like a vehicle trunk, ALife_fnc_containerTransfer), spawn
    at it and use its garage (ALife_fnc_garage, placement "house:<key>") --
    a roller-door garage always has one; a house once its owner has built
    it (CfgHouses >> Garage).
    Police raid a wanted owner's house and seize illegal items from its
    storage; robbers cut the lock while the owner is online.

    Bought houses are kept in ALife_houses (house key -> entry: id, key,
    object, owner, ownerName, price, locked, keys, openUntil, raided, level,
    garage) and in
    the database (houses, house_keys; the extension's "house" command). A
    house's key is "<class>@<x>_<y>": the building's class and where it is,
    in whole metres -- Altis's buildings never move.

    Everyone sees, on the building (public variables):
        alife_house        [id, ownerUid, ownerName, keyUids, storageLevel, hasGarage] ([] = for sale)
        alife_houseLocked  BOOL
        alife_houseOpen    0 = shut, 1 = broken into, 2 = raided by police
        bis_disabled_Door_N  1 = that door won't open (Arma's own doors)

    Modes:
        ["load"]                          - (serverInit) bought houses from the database
        ["buy", unit, house]              *
        ["sell", unit, house]             *  (storage must be empty)
        ["lock", unit, house]             *  lock / unlock: owner, key holders
        ["storage", unit, house]          *  open its storage (items and cash)
        ["gear", unit, house]             *  open its gear storage: a crate in Arma's inventory, one
                                             person at a time (weapons, clothing, magazines)
        ["gearSave", unit, house]         *  save the open gear crate (Take / Put)
        ["gearClose", unit, house]        *  save it and take it away
        ["upgrade", unit, house]          *  the owner: one storage level up (CfgHouses >> Upgrades), from the bank
        ["buildGarage", unit, house]      *  the owner: a garage at a house (CfgHouses >> Garage), from the bank
        ["giveKey", unit, house, player]  *  the owner gives someone nearby a key
        ["changeLocks", unit, house]      *  the owner: every key stops working
        ["raid", unit, house]             *  police: start breaking the door in (owner wanted)
        ["breakIn", unit, house]          *  a civilian: start cutting the lock (Bolt Cutters)
        ["finish", unit, house]           *  their progress bar ran out
        ["search", unit, house]           *  police, in a raided house: seize illegal items
        ["canUse", unit, objNull, container] - (server) BOOL: may they use this storage?
        ["access", unit, house]           - (server) BOOL: it has a garage; owner / key holder, close enough
        ["save", containerId]             - (server) save a house's storage
        ["gearShut", key]                 - (server) save and take away a house's gear crate (walked off, left, died)
        ["shut", key]                     - (server) a broken-into house shuts again (brokenFor)
        ["alarmCheck", key]               - (server) a break-in that was given up: alarm off
        ["spawns", uid]                   - (server) [[key, name, description, position], ...]
        ["mine", uid]                     - (server) [[id, name, position, owned], ...] for the map
*/

params [["_mode", "", [""]], ["_unit", objNull, [objNull, ""]], ["_house", objNull, [objNull]], ["_arg", objNull]];

if (!isServer) exitWith {};
if (isNil "ALife_houses") then { ALife_houses = createHashMap; ALife_housePending = createHashMap; };
if (isNil "ALife_houseBoxes") then { ALife_houseBoxes = createHashMap; }; // house key -> [gear crate, uid of who has it open]
private _cfg = missionConfigFile >> "CfgHouses";

// ---- Helpers ---------------------------------------------------------------
private _fnc_key = {
    private _p = getPosWorld _this;
    format ["%1@%2_%3", typeOf _this, round (_p select 0), round (_p select 1)]
};
private _fnc_object = {
    private _at = _this find "@";
    private _class = _this select [0, _at];
    private _xy = (_this select [_at + 1]) splitString "_";
    private _pos = [parseNumber (_xy param [0, "0"]), parseNumber (_xy param [1, "0"]), 0];
    private _key = _this;
    ((nearestObjects [_pos, [_class], 8]) select { (_x call _fnc_key) == _key }) param [0, objNull]
};
private _fnc_size = { _cfg >> "Sizes" >> getText (_cfg >> "Buildings" >> typeOf _this >> "size") };
// How much fits ("storage": items, "gear": the crate), with its upgrades.
private _fnc_capacity = {
    params ["_e", "_what"];
    round (getNumber (((_e get "object") call _fnc_size) >> _what) * (1 + (_e getOrDefault ["level", 0]) * getNumber (_cfg >> "Upgrades" >> "addPerLevel")))
};
// A vehicle garage: every roller-door garage, and houses that had one built.
private _fnc_hasGarage = {
    getText (((_this get "object") call _fnc_size) >> "kind") == "garage" || { _this getOrDefault ["garage", false] }
};
// "Small house, Kavala".
private _fnc_name = {
    private _town = nearestLocations [getPosWorld _this, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 3000];
    private _size = getText ((_this call _fnc_size) >> "name");
    if (_town isEqualTo []) exitWith { _size };
    format ["%1, %2", _size, text (_town select 0)]
};
private _fnc_publish = {
    private _e = _this;
    private _o = _e get "object";
    _o setVariable ["alife_house", [_e get "id", _e get "owner", _e get "ownerName", _e get "keys", _e getOrDefault ["level", 0], _e call _fnc_hasGarage], true];
    _o setVariable ["alife_houseLocked", _e get "locked", true];
    _o setVariable ["alife_houseOpen", [[0, 1] select (time < (_e getOrDefault ["openUntil", 0])), 2] select (_e getOrDefault ["raided", false]), true];
};
// Every door locked (and shut) or free.
private _fnc_doors = {
    params ["_o", "_locked"];
    for "_i" from 1 to (getNumber (configFile >> "CfgVehicles" >> typeOf _o >> "numberOfDoors")) do {
        _o setVariable [format ["bis_disabled_Door_%1", _i], [0, 1] select _locked, true];
        if (_locked) then { [_o, _i, 0] call BIS_fnc_door; };
    };
};
private _fnc_unitOf = { private _u = _this; (allPlayers select { getPlayerUID _x == _u }) param [0, objNull] };
private _fnc_refresh = { { private _p = _x call _fnc_unitOf; if (!isNull _p) then { [_p] call ALife_fnc_requestPhoneData; }; } forEach _this; };
private _fnc_tell = {
    params ["_uid", "_text", ["_type", "info"]];
    private _p = _uid call _fnc_unitOf;
    if (!isNull _p) then { [_text, _type] remoteExecCall ["ALife_fnc_notify", owner _p]; };
};
// Police (and the owner): a break-in's map marker on or off.
private _fnc_alarm = {
    params ["_e", "_on", ["_text", ""]];
    private _pos = getPosWorld (_e get "object");
    {
        if ((_x getVariable ["alife_faction", ""]) == "cop" || { getPlayerUID _x == (_e get "owner") }) then {
            ["alarm", [_e get "id", _on, _pos, _text]] remoteExecCall ["ALife_fnc_houseMenu", owner _x];
        };
    } forEach allPlayers;
};
// The storage container ("house_<id>"), loaded from the database the first time.
private _fnc_container = {
    private _e = _this;
    if (isNil "ALife_containers") then { ALife_containers = createHashMap; ALife_containerCount = 0; };
    private _id = format ["house_%1", _e get "id"];
    if (_id in ALife_containers) exitWith { _id };
    private _r = ["house", ["get", _e get "id"]] call ALife_fnc_extension;
    if ((_r select [0, 3]) != "OK:") exitWith { diag_log format ["[ALife] house %1 storage load failed: %2", _e get "id", _r]; "" };
    private _data = createHashMapFromArray ((parseSimpleArray (_r select [3])) select { _x isEqualType [] && { count _x == 2 } && { (_x select 0) isEqualType "" } });
    private _stock = createHashMap;
    { if (_x isEqualTypeParams ["", 0] && { (_x select 1) > 0 }) then { _stock set [_x select 0, _x select 1]; }; } forEach (_data getOrDefault ["items", []]);
    private _cash = _data getOrDefault ["cash", 0];
    if !(_cash isEqualType 0) then { _cash = 0; };
    ALife_containers set [_id, createHashMapFromArray [
        ["object", _e get "object"],
        ["kind", "house"],
        ["houseKey", _e get "key"],
        ["title", (_e get "object") call _fnc_name],
        ["items", _stock],
        ["cash", _cash],
        ["capacity", [_e, "storage"] call _fnc_capacity],
        ["created", time]
    ]];
    _id
};
// ---- Gear storage: a crate, like a police locker's (ALife_fnc_gearCrate) ----
// The gear in the database (answered in parts); a STRING if it couldn't be read.
private _fnc_gearLoad = {
    private _e = _this;
    private _text = "";
    private _parts = 1;
    private _ok = true;
    for "_i" from 0 to 200 do {
        if (_i >= _parts) exitWith {};
        private _r = ["house", ["gear", _e get "id", str _i]] call ALife_fnc_extension;
        if ((_r select [0, 3]) != "OK:") exitWith { _ok = false; diag_log format ["[ALife] house %1 gear load failed: %2", _e get "id", _r]; };
        private _rest = _r select [3];
        private _colon = _rest find ":";
        _parts = parseNumber (_rest select [0, _colon]);
        _text = _text + (_rest select [_colon + 1]);
    };
    if (!_ok) exitWith { "ERROR" };
    private _gear = parseSimpleArray _text;
    if !(_gear isEqualType []) exitWith { [] };
    _gear
};
// Save the open crate of a house (by key); true if saved (or nothing's open).
private _fnc_gearSave = {
    private _key = _this;
    (ALife_houseBoxes getOrDefault [_key, []]) params [["_box", objNull]];
    private _e = ALife_houses getOrDefault [_key, createHashMap];
    if (isNull _box || { count _e == 0 }) exitWith { true };
    private _r = ["house", ["setGear", _e get "id", str (["read", _box] call ALife_fnc_gearCrate)]] call ALife_fnc_extension;
    if (_r != "OK") then { diag_log format ["[ALife] house %1 gear save failed: %2", _e get "id", _r]; };
    _r == "OK"
};
// Save it and take it away; false (and it stays, hidden) if it couldn't be saved.
private _fnc_gearClose = {
    private _key = _this;
    (ALife_houseBoxes getOrDefault [_key, []]) params [["_box", objNull]];
    if (isNull _box) exitWith { ALife_houseBoxes deleteAt _key; true };
    if (!(_key call _fnc_gearSave)) exitWith { false };
    deleteVehicle _box;
    ALife_houseBoxes deleteAt _key;
    true
};
private _fnc_canUse = {
    params ["_who", "_e"];
    private _uid = getPlayerUID _who;
    (_e get "owner") == _uid || { _uid in (_e get "keys") }
        || { time < (_e getOrDefault ["openUntil", 0]) && { (_who getVariable ["alife_faction", ""]) == "civ" } }
};
private _fnc_save = {
    private _c = (missionNamespace getVariable ["ALife_containers", createHashMap]) getOrDefault [_this, createHashMap];
    if (count _c == 0) exitWith { false };
    private _e = ALife_houses getOrDefault [_c get "houseKey", createHashMap];
    if (count _e == 0) exitWith { false };
    private _stock = _c get "items";
    private _r = ["house", ["storage", _e get "id", str [["items", (keys _stock) apply { [_x, _stock get _x] }], ["cash", _c get "cash"]]]] call ALife_fnc_extension;
    if (_r != "OK") then { diag_log format ["[ALife] house %1 storage save failed: %2", _e get "id", _r]; };
    _r == "OK"
};
// Shops, processors, receptionists, the jail and the evidence vault keep their buildings.
private _fnc_blocked = {
    private _pos = getPosWorld _this;
    private _near = getNumber (_cfg >> "blockedNear");
    if (isNil "ALife_houseBlocked") then {
        private _spots = [];
        {
            { private _o = missionNamespace getVariable [_x, objNull]; if (!isNull _o) then { _spots pushBack getPosWorld _o; }; } forEach getArray (_x >> "npcs");
            { if (_x in allMapMarkers) then { _spots pushBack getMarkerPos _x; }; } forEach getArray (_x >> "markers");
        } forEach (("true" configClasses (missionConfigFile >> "CfgShops")) + ("true" configClasses (missionConfigFile >> "CfgGarage" >> "Places")));
        { { if (_x in allMapMarkers) then { _spots pushBack getMarkerPos _x; }; } forEach getArray (_x >> "markers"); } forEach ("true" configClasses (missionConfigFile >> "CfgProcessing"));
        {
            private _o = missionNamespace getVariable [_x, objNull];
            if (!isNull _o) then { _spots pushBack getPosWorld _o; };
        } forEach (getArray (missionConfigFile >> "CfgALife" >> "Lockers" >> "cop") + getArray (missionConfigFile >> "CfgALife" >> "Lockers" >> "medic")
            + ((["entrance", "vaultDoor", "keypad", "vault"]) apply { getText (missionConfigFile >> "CfgALife" >> "Evidence" >> _x) }));
        { if (_x in allMapMarkers) then { _spots pushBack getMarkerPos _x; }; } forEach (getArray (missionConfigFile >> "CfgJail" >> "markers") + getArray (_cfg >> "blockedMarkers"));
        ALife_houseBlocked = _spots;
    };
    (ALife_houseBlocked findIf { _x distance2D _pos < _near }) >= 0
};
// Crime for a robber (added once per break-in).
private _fnc_wanted = {
    private _who = _this;
    private _crime = missionConfigFile >> "CfgCrimes" >> getText (_cfg >> "crime");
    if (!isClass _crime || { (_who getVariable ["alife_faction", ""]) != "civ" }) exitWith {};
    private _uid = getPlayerUID _who;
    private _bounty = getNumber (_crime >> "bounty");
    private _r = ["wanted", ["add", _uid, configName _crime, str _bounty, ""]] call ALife_fnc_extension;
    if (_r select [0, 3] != "OK:") exitWith { diag_log format ["[ALife] house break-in wanted add failed: %1", _r]; };
    private _record = ALife_sessions getOrDefault [_uid, createHashMap];
    private _total = (_record getOrDefault ["civ_bounty", 0]) + _bounty;
    _record set ["civ_bounty", _total];
    _who setVariable ["alife_bounty", _total, true];
};

// ---- Server-only modes -------------------------------------------------------
switch (_mode) do {
    case "load": {
        ALife_houses = createHashMap;
        private _after = "0";
        private _count = 0;
        while { true } do {
            private _r = ["house", ["list", _after]] call ALife_fnc_extension;
            if ((_r select [0, 3]) != "OK:") exitWith { diag_log format ["[ALife] houses failed to load: %1", _r]; };
            private _rows = parseSimpleArray (_r select [3]);
            {
                _x params [["_id", ""], ["_key", ""], ["_owner", ""], ["_ownerName", ""], ["_price", 0], ["_locked", true], ["_keys", []], ["_level", 0], ["_garage", false]];
                private _o = _key call _fnc_object;
                if (isNull _o) then {
                    diag_log format ["[ALife] house %1 (%2): the building isn't on the map", _id, _key];
                } else {
                    private _e = createHashMapFromArray [["id", _id], ["key", _key], ["object", _o], ["owner", _owner], ["ownerName", _ownerName],
                        ["price", _price], ["locked", _locked], ["keys", _keys], ["openUntil", 0], ["raided", false], ["level", _level], ["garage", _garage]];
                    ALife_houses set [_key, _e];
                    _e call _fnc_publish;
                    [_o, _locked] call _fnc_doors;
                    _count = _count + 1;
                };
                _after = _id;
            } forEach _rows;
            if (count _rows < 40) exitWith {};
        };
        diag_log format ["[ALife] houses: %1 owned", _count];
    };
    case "canUse": {
        private _container = [_arg, createHashMap] select !(_arg isEqualType createHashMap);
        private _e = ALife_houses getOrDefault [_container getOrDefault ["houseKey", ""], createHashMap];
        count _e > 0 && { [_unit, _e] call _fnc_canUse }
    };
    case "access": {
        private _e = if (isNull _house) then { createHashMap } else { ALife_houses getOrDefault [_house call _fnc_key, createHashMap] };
        private _uid = getPlayerUID _unit;
        count _e > 0 && { _e call _fnc_hasGarage } && { (_e get "owner") == _uid || { _uid in (_e get "keys") } } && { _unit distance _house <= getNumber (_cfg >> "range") }
    };
    case "save": { _unit call _fnc_save };
    case "gearShut": {
        private _key = _unit;
        if (!(_key call _fnc_gearClose)) then {
            // Couldn't save: try again shortly (the crate stays, hidden, until then).
            _key spawn { sleep 10; ["gearShut", _this] call ALife_fnc_house; };
        };
    };
    case "alarmCheck": {
        private _e = ALife_houses getOrDefault [_unit, createHashMap];
        if (count _e > 0 && { time >= (_e getOrDefault ["openUntil", 0]) }) then { [_e, false] call _fnc_alarm; };
    };
    case "shut": {
        private _e = ALife_houses getOrDefault [_unit, createHashMap];
        if (count _e == 0 || { (_e getOrDefault ["openUntil", 0]) <= 0 } || { time < (_e get "openUntil") }) exitWith {};
        _e set ["openUntil", 0];
        _e call _fnc_publish;
        [_e get "object", _e get "locked"] call _fnc_doors;
        [_e, false] call _fnc_alarm;
    };
    case "spawns": {
        private _uid = _unit;
        private _out = [];
        {
            if ((_y get "owner") == _uid || { _uid in (_y get "keys") }) then {
                private _o = _y get "object";
                private _pos = _o buildingPos 0;
                if (_pos isEqualTo [0, 0, 0]) then { _pos = getPosATL _o; };
                _out pushBack [format ["house_%1", _y get "id"], _o call _fnc_name,
                    ["Yours.", format ["%1's (you have a key).", _y get "ownerName"]] select ((_y get "owner") != _uid), _pos];
            };
        } forEach ALife_houses;
        _out
    };
    case "mine": {
        private _uid = _unit;
        private _out = [];
        {
            if ((_y get "owner") == _uid || { _uid in (_y get "keys") }) then {
                _out pushBack [_y get "id", (_y get "object") call _fnc_name, getPosWorld (_y get "object"), (_y get "owner") == _uid];
            };
        } forEach ALife_houses;
        _out
    };
    default {
        // ---- Client requests ---------------------------------------------------
        if (!(_unit isEqualType objNull) || { isNull _unit } || { isNull _house }) exitWith {};
        if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith { ["spoof", _unit, "house", remoteExecutedOwner] call ALife_fnc_anticheat; };
        // The open gear crate: saved on every Take / Put (as often as they move things -- not rate limited).
        if (_mode in ["gearSave", "gearClose"]) exitWith {
            private _key = _house call _fnc_key;
            (ALife_houseBoxes getOrDefault [_key, []]) params [["_box", objNull], ["_by", ""]];
            if (isNull _box || { _by != getPlayerUID _unit }) exitWith {};
            if (_mode == "gearSave") exitWith { _key call _fnc_gearSave; };
            if (!(_key call _fnc_gearClose)) then {
                ["The gear storage couldn't be saved. Close it again in a moment.", "warning"] remoteExecCall ["ALife_fnc_notify", owner _unit];
            };
        };
        if (isRemoteExecuted && { ["rate", _unit, "house"] call ALife_fnc_anticheat }) exitWith {};
        private _owner = owner _unit;
        private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
        private _uid = getPlayerUID _unit;
        private _faction = _unit getVariable ["alife_faction", ""];
        private _record = ALife_sessions getOrDefault [_uid, createHashMap];
        if (!alive _unit || { (_record getOrDefault ["status", ""]) != "OK" }) exitWith {};
        if (!isClass (_cfg >> "Buildings" >> typeOf _house)) exitWith {};
        if (_unit distance _house > getNumber (_cfg >> "range") + 2) exitWith { "Get closer to the house." call _fnc_reply; };
        private _key = _house call _fnc_key;
        private _e = ALife_houses getOrDefault [_key, createHashMap];
        private _mineHouse = count _e > 0 && { (_e get "owner") == _uid };
        private _hasKey = count _e > 0 && { _mineHouse || { _uid in (_e get "keys") } };
        private _name = _house call _fnc_name;
        private _money = { "$" + ([_this] call BIS_fnc_numberText) };

        switch (_mode) do {
            case "buy": {
                if (_faction != "civ") exitWith { "Only civilians can buy houses and garages." call _fnc_reply; };
                if (count _e > 0) exitWith { "This house already has an owner." call _fnc_reply; };
                if (_house call _fnc_blocked) exitWith { "This one isn't for sale." call _fnc_reply; };
                private _price = getNumber ((_house call _fnc_size) >> "price");
                private _kind = ["house", "garage"] select (getText ((_house call _fnc_size) >> "kind") == "garage");
                private _max = getNumber (_cfg >> (["maxOwned", "maxGarages"] select (_kind == "garage")));
                if (_price <= 0) exitWith {};
                private _token = format ["house-%1-%2-%3", _uid, round (diag_tickTime * 1000), floor random 1e6];
                private _r = ["house", ["buy", _uid, _key, _price toFixed 0, str _max, _token, _kind]] call ALife_fnc_extension;
                if ((_r select [0, 3]) != "OK:") exitWith {
                    switch (_r) do {
                        case "LIMIT": { format ["You already own %1 %2s, the most you can. Sell one first.", _max, _kind] call _fnc_reply; };
                        case "INSUFFICIENT": { format ["It's %1, from your bank. You don't have enough.", _price call _money] call _fnc_reply; };
                        case "TAKEN": { "Someone else just bought it." call _fnc_reply; };
                        default { diag_log format ["[ALife] house buy %1 by %2 failed: %3", _key, _uid, _r]; "Couldn't buy it. Try again." call _fnc_reply; };
                    };
                };
                _record set ["civ_bank", (_record getOrDefault ["civ_bank", 0]) - _price];
                _e = createHashMapFromArray [["id", _r select [3]], ["key", _key], ["object", _house], ["owner", _uid], ["ownerName", name _unit],
                    ["price", _price], ["locked", true], ["keys", []], ["openUntil", 0], ["raided", false], ["level", 0], ["garage", false]];
                ALife_houses set [_key, _e];
                _e call _fnc_publish;
                [_house, true] call _fnc_doors;
                diag_log format ["[ALife] %1 bought house %2 (%3) for $%4", _uid, _e get "id", _key, _price];
                ["log", _unit, "house.buy", [["house", _key], ["id", _e get "id"], ["price", _price]]] call ALife_fnc_anticheat;
                [format ["You bought %1 for %2. It's locked: Windows on it to unlock it, use the storage, give keys and more.", _name, _price call _money], "success"] call _fnc_reply;
                [_unit] call ALife_fnc_requestPhoneData;
            };

            case "sell": {
                if (!_mineHouse) exitWith { "This isn't your house." call _fnc_reply; };
                private _cid = _e call _fnc_container;
                if (_cid == "") exitWith { "Couldn't check the storage. Try again." call _fnc_reply; };
                private _c = ALife_containers get _cid;
                if (count (_c get "items") > 0 || { (_c get "cash") > 0 }) exitWith { "Empty the storage before you sell." call _fnc_reply; };
                if (!isNull ((ALife_houseBoxes getOrDefault [_key, []]) param [0, objNull])) exitWith { "Someone's using the gear storage. Try again when it's closed." call _fnc_reply; };
                private _gear = _e call _fnc_gearLoad;
                if (_gear isEqualType "") exitWith { "Couldn't check the gear storage. Try again." call _fnc_reply; };
                if (!(["empty", _gear] call ALife_fnc_gearCrate)) exitWith { "Empty the gear storage (weapons, clothing) before you sell." call _fnc_reply; };
                private _payout = round ((_e get "price") * getNumber (_cfg >> "sellRate"));
                private _token = format ["hsell-%1-%2-%3", _uid, _e get "id", round (diag_tickTime * 1000)];
                private _r = ["house", ["sell", _e get "id", _uid, _payout toFixed 0, _token]] call ALife_fnc_extension;
                if ((_r select [0, 3]) != "OK:") exitWith { diag_log format ["[ALife] house sell %1 by %2 failed: %3", _e get "id", _uid, _r]; "Couldn't sell it. Try again." call _fnc_reply; };
                _record set ["civ_bank", (_record getOrDefault ["civ_bank", 0]) + _payout];
                private _hadKeys = _e get "keys";
                ALife_houses deleteAt _key;
                ALife_containers deleteAt _cid;
                if (time < (_e getOrDefault ["openUntil", 0])) then { [_e, false] call _fnc_alarm; };
                _house setVariable ["alife_house", [], true];
                _house setVariable ["alife_houseLocked", false, true];
                _house setVariable ["alife_houseOpen", 0, true];
                [_house, false] call _fnc_doors;
                diag_log format ["[ALife] %1 sold house %2 (%3) for $%4", _uid, _e get "id", _key, _payout];
                ["log", _unit, "house.sell", [["house", _key], ["id", _e get "id"], ["payout", _payout]]] call ALife_fnc_anticheat;
                [format ["Sold %1 for %2. It's in your bank.", _name, _payout call _money], "success"] call _fnc_reply;
                ([_uid] + _hadKeys) call _fnc_refresh;
            };

            case "lock": {
                if (!_hasKey) exitWith { "You don't have a key to this house." call _fnc_reply; };
                private _lock = !(_e get "locked") || { time < (_e getOrDefault ["openUntil", 0]) } || { _e getOrDefault ["raided", false] };
                private _r = ["house", ["lock", _e get "id", ["0", "1"] select _lock]] call ALife_fnc_extension;
                if (_r != "OK") exitWith { diag_log format ["[ALife] house lock %1 failed: %2", _e get "id", _r]; "Couldn't do that. Try again." call _fnc_reply; };
                private _wasOpen = time < (_e getOrDefault ["openUntil", 0]);
                _e set ["locked", _lock];
                if (_lock) then { _e set ["openUntil", 0]; _e set ["raided", false]; };
                _e call _fnc_publish;
                [_house, _lock] call _fnc_doors;
                if (_wasOpen && { _lock }) then { [_e, false] call _fnc_alarm; };
                [["Unlocked.", "Locked. Every door is shut."] select _lock, "success"] call _fnc_reply;
            };

            case "storage": {
                if (count _e == 0) exitWith { "Nobody owns this house." call _fnc_reply; };
                if (!([_unit, _e] call _fnc_canUse)) exitWith { "It's locked." call _fnc_reply; };
                private _cid = _e call _fnc_container;
                if (_cid == "") exitWith { "Couldn't open the storage. Try again." call _fnc_reply; };
                [_unit, _cid] call ALife_fnc_containerSend;
            };

            case "gear": {
                if (count _e == 0) exitWith { "Nobody owns this house." call _fnc_reply; };
                if (!([_unit, _e] call _fnc_canUse)) exitWith { "It's locked." call _fnc_reply; };
                // One crate per house, one person at a time (two crates of the same gear would copy it).
                (ALife_houseBoxes getOrDefault [_key, []]) params [["_old", objNull], ["_by", ""]];
                if (!isNull _old && { _by != _uid }) exitWith { "Someone else is using the gear storage." call _fnc_reply; };
                if (!(_key call _fnc_gearClose)) exitWith { "The gear storage is busy saving. Try again in a moment." call _fnc_reply; };
                private _gear = _e call _fnc_gearLoad;
                if (_gear isEqualType "") exitWith { "Couldn't open the gear storage. Try again." call _fnc_reply; };
                private _box = createVehicle [getText (_cfg >> "gearCrate"), [0, 0, 0], [], 0, "CAN_COLLIDE"];
                _box setPosASL AGLToASL (_unit modelToWorld [0, 0.8, 0]);  // on their floor, upstairs too
                _box setDir getDir _unit;
                _box allowDamage false;
                clearWeaponCargoGlobal _box;
                clearMagazineCargoGlobal _box;
                clearItemCargoGlobal _box;
                clearBackpackCargoGlobal _box;
                _box setMaxLoad ([_e, "gear"] call _fnc_capacity);
                ["fill", _box, _gear] call ALife_fnc_gearCrate;
                // Hidden on everyone else's screen (ALife_fnc_lockerClient, as a locker's crate).
                _box setVariable ["alife_lockerOwner", _uid, true];
                _box setVariable ["alife_lockerHouse", _house, true];
                ["hide", _box] remoteExecCall ["ALife_fnc_lockerClient", -_owner, _box];
                ALife_houseBoxes set [_key, [_box, _uid]];
                ["opened", _box] remoteExecCall ["ALife_fnc_lockerClient", _owner];
                diag_log format ["[ALife] %1 opened the gear storage of house %2", _uid, _e get "id"];
                // Walked off, left, died, or locked out (the owner locked up after a break-in): saved and removed.
                [_key, _box, _unit] spawn {
                    params ["_key", "_box", "_unit"];
                    private _check = createHashMapFromArray [["houseKey", _key]];
                    waitUntil {
                        sleep 2;
                        isNull _box || { isNull _unit } || { !alive _unit } || { _unit distance _box > 12 }
                            || { !(["canUse", _unit, objNull, _check] call ALife_fnc_house) }
                    };
                    if (!isNull _box) then { ["gearShut", _key] call ALife_fnc_house; };
                };
            };

            case "upgrade": {
                if (!_mineHouse) exitWith { "Only the owner can upgrade the storage." call _fnc_reply; };
                private _max = getNumber (_cfg >> "Upgrades" >> "levels");
                private _level = _e getOrDefault ["level", 0];
                if (_level >= _max) exitWith { "The storage is as big as it gets." call _fnc_reply; };
                private _cost = round (getNumber ((_house call _fnc_size) >> "price") * getNumber (_cfg >> "Upgrades" >> "costRate") * (_level + 1));
                if (_cost <= 0) exitWith {};
                private _token = format ["hup-%1-%2-%3", _uid, _e get "id", round (diag_tickTime * 1000)];
                private _r = ["house", ["upgrade", _e get "id", _uid, _cost toFixed 0, str _max, _token]] call ALife_fnc_extension;
                if ((_r select [0, 3]) != "OK:") exitWith {
                    if (_r == "INSUFFICIENT") then {
                        format ["The upgrade is %1, from your bank. You don't have enough.", _cost call _money] call _fnc_reply;
                    } else {
                        diag_log format ["[ALife] house upgrade %1 by %2 failed: %3", _e get "id", _uid, _r];
                        "Couldn't upgrade it. Try again." call _fnc_reply;
                    };
                };
                _record set ["civ_bank", (_record getOrDefault ["civ_bank", 0]) - _cost];
                _e set ["level", parseNumber (_r select [3])];
                _e call _fnc_publish;
                // Already loaded / open: bigger now.
                private _c = (missionNamespace getVariable ["ALife_containers", createHashMap]) getOrDefault [format ["house_%1", _e get "id"], createHashMap];
                if (count _c > 0) then { _c set ["capacity", [_e, "storage"] call _fnc_capacity]; };
                private _box = (ALife_houseBoxes getOrDefault [_key, []]) param [0, objNull];
                if (!isNull _box) then { _box setMaxLoad ([_e, "gear"] call _fnc_capacity); };
                diag_log format ["[ALife] %1 upgraded house %2 storage to level %3 for $%4", _uid, _e get "id", _e get "level", _cost];
                ["log", _unit, "house.upgrade", [["house", _key], ["id", _e get "id"], ["level", _e get "level"], ["cost", _cost]]] call ALife_fnc_anticheat;
                [format ["Storage upgraded to level %1 of %2 for %3: room for %4 items and more gear.", _e get "level", _max, _cost call _money,
                    [_e, "storage"] call _fnc_capacity], "success"] call _fnc_reply;
            };

            case "buildGarage": {
                if (!_mineHouse) exitWith { "Only the owner can build a garage." call _fnc_reply; };
                if (_e call _fnc_hasGarage) exitWith { "It already has a garage." call _fnc_reply; };
                private _need = getNumber (_cfg >> "Garage" >> "minLevel");
                if ((_e getOrDefault ["level", 0]) < _need) exitWith { format ["Upgrade the storage to level %1 first.", _need] call _fnc_reply; };
                private _cost = getNumber (_cfg >> "Garage" >> "price");
                if (_cost <= 0) exitWith {};
                private _token = format ["hgar-%1-%2-%3", _uid, _e get "id", round (diag_tickTime * 1000)];
                private _r = ["house", ["garage", _e get "id", _uid, _cost toFixed 0, str _need, _token]] call ALife_fnc_extension;
                if ((_r select [0, 3]) != "OK:") exitWith {
                    if (_r == "INSUFFICIENT") then {
                        format ["A garage is %1, from your bank. You don't have enough.", _cost call _money] call _fnc_reply;
                    } else {
                        diag_log format ["[ALife] house garage %1 by %2 failed: %3", _e get "id", _uid, _r];
                        "Couldn't build it. Try again." call _fnc_reply;
                    };
                };
                _record set ["civ_bank", (_record getOrDefault ["civ_bank", 0]) - _cost];
                _e set ["garage", true];
                _e call _fnc_publish;
                diag_log format ["[ALife] %1 built a garage at house %2 for $%3", _uid, _e get "id", _cost];
                ["log", _unit, "house.garage", [["house", _key], ["id", _e get "id"], ["cost", _cost]]] call ALife_fnc_anticheat;
                [format ["Garage built for %1: Windows on the house, Garage, to store and take out your vehicles here.", _cost call _money], "success"] call _fnc_reply;
            };

            case "giveKey": {
                if (!_mineHouse) exitWith { "Only the owner can give keys." call _fnc_reply; };
                private _them = _arg;
                if (!(_them isEqualType objNull) || { isNull _them } || { !isPlayer _them } || { !alive _them } || { _them == _unit } || { _them distance _unit > 5 }) exitWith { "Stand next to them first." call _fnc_reply; };
                private _theirs = getPlayerUID _them;
                private _keys = +(_e get "keys");
                if (_theirs in _keys) exitWith { format ["%1 already has a key.", name _them] call _fnc_reply; };
                private _r = ["house", ["keyAdd", _e get "id", _theirs]] call ALife_fnc_extension;
                if (_r != "OK") exitWith { diag_log format ["[ALife] house key %1 -> %2 failed: %3", _e get "id", _theirs, _r]; "Couldn't do that. Try again." call _fnc_reply; };
                _keys pushBack _theirs;
                _e set ["keys", _keys];
                _e call _fnc_publish;
                ["log", _unit, "house.key", [["house", _key], ["to", _theirs]]] call ALife_fnc_anticheat;
                [format ["%1 has a key now.", name _them], "success"] call _fnc_reply;
                [format ["%1 gave you a key: %2. It's on your map, and you can spawn there.", name _unit, _name], "success"] remoteExecCall ["ALife_fnc_notify", owner _them];
                [_them] call ALife_fnc_requestPhoneData;
            };

            case "changeLocks": {
                if (!_mineHouse) exitWith { "Only the owner can change the locks." call _fnc_reply; };
                private _old = _e get "keys";
                if (_old isEqualTo []) exitWith { "Nobody else has a key." call _fnc_reply; };
                private _r = ["house", ["keyClear", _e get "id"]] call ALife_fnc_extension;
                if (_r != "OK") exitWith { diag_log format ["[ALife] house keyClear %1 failed: %2", _e get "id", _r]; "Couldn't do that. Try again." call _fnc_reply; };
                _e set ["keys", []];
                _e call _fnc_publish;
                [format ["Locks changed: %1 key%2 stopped working.", count _old, ["", "s"] select (count _old != 1)], "success"] call _fnc_reply;
                _old call _fnc_refresh;
            };

            case "raid": {
                if (_faction != "cop") exitWith {};
                if (count _e == 0) exitWith { "Nobody owns this house." call _fnc_reply; };
                if (_e getOrDefault ["raided", false]) exitWith { "It's already been raided. Search the storage." call _fnc_reply; };
                // The owner must be wanted (online: their record; offline: the database).
                private _ownerUnit = (_e get "owner") call _fnc_unitOf;
                private _wanted = if (!isNull _ownerUnit) then {
                    ((ALife_sessions getOrDefault [_e get "owner", createHashMap]) getOrDefault ["civ_bounty", 0]) > 0
                } else {
                    private _raw = ["wanted", ["list", _e get "owner"]] call ALife_fnc_extension;
                    _raw select [0, 6] != "ERROR:" && { (parseSimpleArray _raw) isNotEqualTo [] }
                };
                if (!_wanted) exitWith { format ["%1 isn't wanted. You need a warrant (they must be wanted) to raid.", _e get "ownerName"] call _fnc_reply; };
                ALife_housePending set [_uid, [_key, "raid", diag_tickTime]];
                ["progress", [_house, getNumber (_cfg >> "raidTime"), "Breaking the door in..."]] remoteExecCall ["ALife_fnc_houseMenu", _owner];
            };

            case "breakIn": {
                if (_faction != "civ") exitWith {};
                if (count _e == 0) exitWith { "Nobody owns this house." call _fnc_reply; };
                if (_hasKey) exitWith { "You have a key." call _fnc_reply; };
                if (!(_e get "locked") || { time < (_e getOrDefault ["openUntil", 0]) }) exitWith { "It's not locked." call _fnc_reply; };
                if (isNull ((_e get "owner") call _fnc_unitOf)) exitWith { "The owner isn't around. Houses can only be broken into while their owner is online." call _fnc_reply; };
                private _cops = count (allPlayers select { (_x getVariable ["alife_faction", ""]) == "cop" });
                if (_cops < getNumber (_cfg >> "minCops")) exitWith { format ["There need to be at least %1 police on duty.", getNumber (_cfg >> "minCops")] call _fnc_reply; };
                private _items = _record getOrDefault ["civ_items", []];
                if ((_items findIf { _x isEqualTypeParams ["", 0] && { (_x select 0) == "boltcutter" } && { (_x select 1) > 0 } }) < 0) exitWith { "You need Bolt Cutters." call _fnc_reply; };
                ALife_housePending set [_uid, [_key, "breakIn", diag_tickTime]];
                [_e, true, format ["Someone's breaking into %1's house!", _e get "ownerName"]] call _fnc_alarm;
                ["progress", [_house, getNumber (_cfg >> "breakInTime"), "Cutting the lock..."]] remoteExecCall ["ALife_fnc_houseMenu", _owner];
                // Given up (walked off, downed): the alarm goes off again a little after it would have finished.
                [_key, getNumber (_cfg >> "breakInTime") + 15] spawn { params ["_key", "_wait"]; sleep _wait; ["alarmCheck", _key] call ALife_fnc_house; };
            };

            case "finish": {
                (ALife_housePending getOrDefault [_uid, []]) params [["_pKey", ""], ["_kind", ""], ["_at", 0]];
                if (_pKey != _key || { count _e == 0 }) exitWith {};
                ALife_housePending deleteAt _uid;
                private _need = getNumber (_cfg >> (["breakInTime", "raidTime"] select (_kind == "raid")));
                if (diag_tickTime - _at < _need - 1.5) exitWith { diag_log format ["[ALife] house %1 by %2 finished too soon", _kind, _uid]; };
                if (_kind == "raid") exitWith {
                    ["house", ["lock", _e get "id", "0"]] call ALife_fnc_extension;
                    _e set ["locked", false];
                    _e set ["raided", true];
                    _e call _fnc_publish;
                    [_house, false] call _fnc_doors;
                    diag_log format ["[ALife] %1 raided house %2 (%3)", _uid, _e get "id", _key];
                    ["log", _unit, "house.raid", [["house", _key], ["owner", _e get "owner"]]] call ALife_fnc_anticheat;
                    ["You're in. Windows on the house: Search the storage (illegal items are seized).", "success"] call _fnc_reply;
                    [_e get "owner", format ["Police raided %1 (yours).", _name], "warning"] call _fnc_tell;
                };
                // A break-in: the bolt cutters are used up, the house stays open a while.
                if (!([_uid, "civ", "boltcutter", -1] call ALife_fnc_itemsChange)) exitWith { [_e, false] call _fnc_alarm; "You need Bolt Cutters." call _fnc_reply; };
                private _until = time + getNumber (_cfg >> "brokenFor");
                _e set ["openUntil", _until];
                _e call _fnc_publish;
                [_house, false] call _fnc_doors;
                _unit call _fnc_wanted;
                [_e, true, format ["%1's house has been broken into!", _e get "ownerName"]] call _fnc_alarm;
                [_e get "owner", format ["%1 (yours) has been broken into! Lock it again to shut them out.", _name], "error"] call _fnc_tell;
                diag_log format ["[ALife] %1 broke into house %2 (%3)", _uid, _e get "id", _key];
                ["log", _unit, "house.breakin", [["house", _key], ["owner", _e get "owner"]]] call ALife_fnc_anticheat;
                ["You're in. Police have been alerted. Windows on the house: the storage.", "warning"] call _fnc_reply;
                [_unit] call ALife_fnc_requestPhoneData;
                // Shut again after brokenFor (unless the owner has locked it already).
                [_key, _until] spawn {
                    params ["_key", "_until"];
                    sleep ((_until - time) max 1);
                    private _e = ALife_houses getOrDefault [_key, createHashMap];
                    if (count _e == 0 || { (_e getOrDefault ["openUntil", 0]) != _until }) exitWith {};
                    ["shut", _key] call ALife_fnc_house;
                };
            };

            case "search": {
                if (_faction != "cop") exitWith {};
                if (count _e == 0 || { !(_e getOrDefault ["raided", false]) }) exitWith { "Raid it first (the owner must be wanted)." call _fnc_reply; };
                private _cid = _e call _fnc_container;
                if (_cid == "") exitWith { "Couldn't open the storage. Try again." call _fnc_reply; };
                private _stock = (ALife_containers get _cid) get "items";
                private _seized = [];
                {
                    if (getNumber (missionConfigFile >> "CfgItems" >> _x >> "illegal") == 1) then { _seized pushBack [_x, _y]; };
                } forEach _stock;
                if (_seized isEqualTo []) exitWith { "Nothing illegal in the storage." call _fnc_reply; };
                { _stock deleteAt (_x select 0); } forEach _seized;
                _cid call _fnc_save;
                [_seized, 0] call ALife_fnc_evidenceDeposit;
                private _what = _seized apply { format ["%1 x%2", getText (missionConfigFile >> "CfgItems" >> (_x select 0) >> "displayName"), _x select 1] };
                ["log", _unit, "police.seize", [["what", _what joinString "; "], ["house", _key]]] call ALife_fnc_anticheat;
                [format ["Seized %1. It's in the evidence vault.", _what joinString ", "], "success"] call _fnc_reply;
            };
        };
    };
};
