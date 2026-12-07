/*
    ALife_fnc_interact (client, the Windows key)

    Everything you do with things around you goes through here (there are
    no scroll-wheel actions):

      - an ATM (any on the map): the bank menu;
      - a vehicle within 8 m: its radial menu (ALife_fnc_vehicleMenu);
      - a dropped bag: opens it in the inventory screen;
      - a shop's NPC (CfgShops npcs[]) or a processor's worker within
        5 m: that shop / processing;
      - a player within 3.5 m (or a downed one): their radial menu
        (ALife_fnc_personMenu) -- restrain, fine, heal, revive, ...;
      - a house (CfgHouses) you're next to and looking at, or standing in:
        its menu (ALife_fnc_houseMenu) -- buy, lock, storage, keys, ...;
      - mining (ALife_mining): stop; in a mine (CfgResources >> CfgGathering):
        start mining (a choice of what to keep where there is one);
      - anything else: your own inventory with the ground beside it, to
        drop things -- or, at your faction's shops (CfgShops) and / or a
        processor (CfgProcessing), a menu with those and Inventory.

    The server checks everything again.

    Returns:
        BOOL - true if the key press was used
*/

if (!alive player || { !(missionNamespace getVariable ["ALife_spawned", false]) } || { dialog } || { player getVariable ["alife_tased", false] }) exitWith { false };

// Mining: Windows again stops it -- before anything else, so a truck parked
// beside you (or a passer-by) doesn't take the key press instead.
if (missionNamespace getVariable ["ALife_mining", false]) exitWith {
    [player, "", "stop"] remoteExecCall ["ALife_fnc_requestGather", 2];
    true
};


private _target = cursorObject;
private _faction = missionNamespace getVariable ["ALife_faction", "civ"];

// In jail: bail, and how long's left.
if (missionNamespace getVariable ["ALife_jailed", false]) exitWith {
    private _left = ((missionNamespace getVariable ["ALife_jailUntil", 0]) - diag_tickTime) max 0;
    private _bail = missionNamespace getVariable ["ALife_jailBail", 0];
    ["open", "Jail", if (_bail > 0) then {
        [[format ["Pay bail $%1 (bank)", [_bail] call BIS_fnc_numberText], { [player] remoteExecCall ["ALife_fnc_jailBail", 2]; }, []]]
    } else { [] }, format ["%1 min left", ceil (_left / 60)]] call ALife_fnc_radial;
    true
};

if ([_target] call ALife_fnc_isAtm && { player distance _target <= getNumber (missionConfigFile >> "CfgALife" >> "atmRange") + 1 }) exitWith {
    ["open"] call ALife_fnc_atm;
    true
};

private _isVehicle = !isNull _target && { alive _target } && { _target isKindOf "LandVehicle" || { _target isKindOf "Air" } || { _target isKindOf "Ship" } };
// At a fuel pump: pay to fill up the vehicle you're in, the one you're
// looking at, or the nearest one beside you (CfgALife >> GasStations).
private _gasCfg = missionConfigFile >> "CfgALife" >> "GasStations";
if ((nearestTerrainObjects [player, ["FUELSTATION"], getNumber (_gasCfg >> "pumpRange"), false]) isNotEqualTo []) then {
    private _onFoot = vehicle player == player;
    private _veh = switch (true) do {
        case (!_onFoot): { vehicle player };
        case (_isVehicle && { player distance _target < getNumber (_gasCfg >> "vehicleRange") }): { _target };
        default { ((nearestObjects [player, ["LandVehicle", "Air", "Ship"], getNumber (_gasCfg >> "vehicleRange")]) select { alive _x }) param [0, objNull] };
    };
    ALife_atPump = !isNull _veh;
    if (ALife_atPump) then { ["menu", [_veh, _onFoot && { _isVehicle } && { player distance _target < 8 }]] call ALife_fnc_gasClient; };
} else { ALife_atPump = false; };
if (ALife_atPump) exitWith { true };

if (_isVehicle && { player distance _target < 8 } && { vehicle player == player }) exitWith {
    ["open", _target] call ALife_fnc_vehicleMenu;
    true
};

// Escorting someone: they're attached in front of you, so they're never the
// thing you're looking at -- their menu (Stop escorting, Put in vehicle...).
private _escorted = (attachedObjects player) select { _x isKindOf "CAManBase" && { alive _x } && { _x getVariable ["alife_restrained", false] } };
if (_escorted isNotEqualTo []) exitWith {
    ["open", _escorted select 0] call ALife_fnc_personMenu;
    true
};

// ---- The evidence vault (CfgALife >> Evidence) ---------------------------
private _evCfg = missionConfigFile >> "CfgALife" >> "Evidence";
private _evStages = ["entrance", "vaultDoor", "keypad", "vault"];
private _evName = if (isNull _target) then { "" } else { vehicleVarName _target };
private _evAt = if (_evName == "") then { -1 } else { _evStages findIf { getText (_evCfg >> _x) == _evName } };
if (_evAt >= 0 && { player distance _target <= getNumber (_evCfg >> "range") + 1 }) exitWith {
    private _stage = _evStages select _evAt;
    // Police -- or staff (game.admin / a server owner), whatever they're playing.
    private _evStaff = (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners")
        || { "game.admin" in ((missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["perms", []]) };
    if (_faction == "cop" || { _evStaff }) exitWith {
        ["open", "Evidence vault", [
            ["What's inside", { [player, "police", "count"] remoteExecCall ["ALife_fnc_evidence", 2]; }, []],
            ["Secure the vault", { [player, "police", "secure"] remoteExecCall ["ALife_fnc_evidence", 2]; }, []],
            ["Clear the evidence", {
                ["open", "Clear all the evidence?", [
                    ["Yes, clear it", { [player, "police", "destroy"] remoteExecCall ["ALife_fnc_evidence", 2]; }, []],
                    ["No", {}, []]
                ], "It can't be undone"] call ALife_fnc_radial;
            }, []]
        ], "Seized items are kept here"] call ALife_fnc_radial;
        true
    };
    if (_faction != "civ") exitWith { true };
    if (_stage == "vault") exitWith {
        // Cracked open: its items and cash (its gear is in its own inventory).
        if (_target in (missionNamespace getVariable ["ALife_groundBags", []])) then {
            [player, _target] remoteExecCall ["ALife_fnc_containerOpen", 2];
        } else {
            ["Crack the keypad to open it.", "info"] call ALife_fnc_toast;
        };
        true
    };
    private _label = switch (_stage) do {
        case "entrance": { "Cut the door (Bolt Cutters)" };
        case "vaultDoor": { "Set a charge (Blasting Charge)" };
        default { "Crack the keypad (Keypad Decoder)" };
    };
    ["open", "Evidence vault", [[_label, { [player, "begin", _this] remoteExecCall ["ALife_fnc_evidence", 2]; }, _stage]]] call ALife_fnc_radial;
    true
};

// ---- Police: seize what's on the ground ----------------------------------
// A dropped weapon / gear (a weapon holder -- hard to look at, so also the
// nearest one in front of you) or a bag of items: into the evidence vault.
private _holder = if (_faction != "cop" || { vehicle player != player }) then { objNull } else {
    if (!isNull _target && { _target isKindOf "WeaponHolder" || { _target isKindOf "WeaponHolderSimulated" } }) then { _target } else {
        ((nearestObjects [player, ["WeaponHolder", "WeaponHolderSimulated"], 3]) select { abs ((player getRelDir _x) - 180) > 120 }) param [0, objNull]
    }
};
if (!isNull _holder && { player distance _holder <= getNumber (_evCfg >> "seizeRange") }) exitWith {
    ["open", "Dropped gear", [["Seize", { [player, "seize", _this] remoteExecCall ["ALife_fnc_evidence", 2]; }, _holder]], "Goes to the evidence vault"] call ALife_fnc_radial;
    true
};
if (_faction == "cop" && { !isNull _target } && { _target in (missionNamespace getVariable ["ALife_groundBags", []]) } && { player distance _target < 4 }) exitWith {
    ["open", "Dropped items", [
        ["Open", { player playActionNow "PutDown"; [player, _this] remoteExecCall ["ALife_fnc_containerOpen", 2]; }, _target],
        ["Seize", { [player, "seize", _this] remoteExecCall ["ALife_fnc_evidence", 2]; }, _target]
    ], "Seize: into the evidence vault"] call ALife_fnc_radial;
    true
};

if (!isNull _target && { _target in (missionNamespace getVariable ["ALife_groundBags", []]) } && { player distance _target < 4 }) exitWith {
    player playActionNow "PutDown"; // reach down to it
    [player, _target] remoteExecCall ["ALife_fnc_containerOpen", 2];
    true
};

// Opening a shop by its kind (CfgShops placement name in _this).
private _openShop = {
    switch (getText (missionConfigFile >> "CfgShops" >> _this >> "type")) do {
        case "clothing": { ["open", _this] call ALife_fnc_clothingShop; };
        case "weapons": { ["open", _this] call ALife_fnc_weaponShop; };
        case "vehicles": { ["open", _this] call ALife_fnc_vehicleShop; };
        case "licences": { ["open", _this] call ALife_fnc_licenceShop; };
        default {
            // A market that buys and sells (the Resource Trader): which way.
            private _shopCfg = ([_this] call ALife_fnc_shopInfo) param [2, configNull];
            if (getArray (_shopCfg >> "items") isNotEqualTo [] && { getArray (_shopCfg >> "buys") isNotEqualTo [] }) then {
                ["open", getText (_shopCfg >> "name"), [
                    ["Buy", { ["open", _this, "buy"] call ALife_fnc_shop; }, _this],
                    ["Sell", { ["open", _this, "sell"] call ALife_fnc_shop; }, _this]
                ]] call ALife_fnc_radial;
            } else {
                ["open", _this] call ALife_fnc_shop;
            };
        };
    };
};

// A police placeable you're looking at: move it or pick it up.
if (!isNull _target && { ((_target getVariable ["alife_placed", []]) param [1, ""]) != "" } && { _faction == "cop" }
    && { player distance _target <= getNumber (missionConfigFile >> "CfgALife" >> "Placeables" >> "pickupRange") }) exitWith {
    private _class = (_target getVariable ["alife_placed", []]) select 1;
    ["open", getText (missionConfigFile >> "CfgItems" >> _class >> "displayName"), [
        ["Move", {
            _this spawn {
                private _at = [typeOf _this, _this] call ALife_fnc_placeMode;
                if (_at isNotEqualTo []) then { ["move", player, _this, _at select 0, _at select 1] remoteExecCall ["ALife_fnc_placeables", 2]; };
            };
        }, _target],
        ["Pick up", { ["pickup", player, _this] remoteExecCall ["ALife_fnc_placeables", 2]; }, _target]
    ]] call ALife_fnc_radial;
    true
};


// A shop / processor NPC you're looking at.
private _near = !isNull _target && { !isPlayer _target } && { player distance _target <= 5 };
private _process = if (_near) then { _target getVariable ["alife_process", ""] } else { "" };
if (_process != "") exitWith {
    // The worker's menu: process, and buy the licence if you don't have it.
    private _cfg = missionConfigFile >> "CfgProcessing" >> _process;
    private _licence = getText (_cfg >> "licence");
    private _lcfg = missionConfigFile >> "CfgLicences" >> _licence;
    private _options = [["Process", { if (isNil "ALife_using") then { [player, _this] remoteExecCall ["ALife_fnc_requestProcess", 2]; }; }, _process]];
    if (_licence != "" && { getNumber (_lcfg >> "price") > 0 }
        && { !(_licence in ((missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["licences", []])) }) then {
        _options pushBack [format ["Buy licence $%1 (%2)", [getNumber (_lcfg >> "price")] call BIS_fnc_numberText, getText (_lcfg >> "payment")],
            { [player, _this] remoteExecCall ["ALife_fnc_buyLicence", 2]; }, _process];
    };
    ["open", getText (_cfg >> "name"), _options] call ALife_fnc_radial;
    true
};
// A shop NPC (CfgShops npcs[]) or your faction's receptionist: the one
// shop it serves, or a wheel of them -- your faction's only, and, at a
// receptionist, your locker.
private _npcName = if (_near) then { vehicleVarName _target } else { "" };
// A garage NPC (CfgGarage >> Places): your garage there, for its kinds of vehicle.
if (_npcName != "") then {
    private _g = ("true" configClasses (missionConfigFile >> "CfgGarage" >> "Places")) select { _npcName in getArray (_x >> "npcs") };
    if (_g isEqualTo []) exitWith {};
    private _mine = _g select { getText (_x >> "side") == _faction };
    private _pdata = missionNamespace getVariable ["ALife_phone", createHashMap];
    private _need = if (_mine isEqualTo []) then { "" } else {
        [_mine select 0, _pdata getOrDefault ["licences", []], _pdata getOrDefault [_faction + "Level", 0]] call ALife_fnc_shopAccess
    };
    switch (true) do {
        case (_mine isEqualTo []): { ["This garage isn't for your faction.", "info"] call ALife_fnc_toast; };
        case (_need != ""): { [format ["You need %1 to use this garage.", _need], "warning"] call ALife_fnc_toast; };
        default { ["open", configName (_mine select 0)] call ALife_fnc_garageMenu; };
    };
    _npcName = "#garage";
};
if (_npcName == "#garage") exitWith { true };
// A gas station cashier: the store, and holding up the till (a civilian with a weapon out).
if (_npcName != "" && { _npcName in getArray (missionConfigFile >> "CfgShops" >> "gas_station" >> "npcs") }) exitWith {
    private _opts = [];
    if (_faction == "civ") then { _opts pushBack ["Store", _openShop, "gas_station"]; };
    if (_faction == "civ" && { currentWeapon player != "" }) then { _opts pushBack ["Rob the till", { [player, "rob", _this] remoteExecCall ["ALife_fnc_gasStation", 2]; }, _target]; };
    if (_opts isEqualTo []) exitWith { ["The cashier only serves civilians.", "info"] call ALife_fnc_toast; true };
    if (count _opts == 1) exitWith { "gas_station" call _openShop; true };
    ["open", name _target, _opts, "Gas station"] call ALife_fnc_radial;
    true
};
private _isReception = _npcName != "" && { _faction in ["cop", "medic"] } && { _npcName in getArray (missionConfigFile >> "CfgALife" >> "Lockers" >> _faction) };
private _npcShops = [];
if (_npcName != "") then {
    {
        if (_npcName in getArray (_x >> "npcs")) then {
            private _info = [configName _x] call ALife_fnc_shopInfo;
            private _side = if (_info isEqualTo []) then { getText (_x >> "side") } else { getText ((_info select 2) >> "side") };
            if (_side == _faction) then { _npcShops pushBack [configName _x, _info param [0, getText (_x >> "type")], if (_info isEqualTo []) then { getText (_x >> "name") } else { getText ((_info select 2) >> "name") }]; };
        };
    } forEach ("true" configClasses (missionConfigFile >> "CfgShops"));
};
// A trader whose shops need a licence it sells (CfgShops licence entry with
// gate = 1, the rebel / cartel trader): without it, only a yes / no to buy
// it; with it, its shops (the licence entry hidden).
private _gates = _npcShops select { (_x select 1) == "licences" && { getNumber (missionConfigFile >> "CfgShops" >> (_x select 0) >> "gate") > 0 } };
private _owned = (missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["licences", []];
private _toBuy = [];
{
    private _place = _x select 0;
    { if !(_x in _owned) then { _toBuy pushBack [_place, _x]; }; } forEach getArray (missionConfigFile >> "CfgShops" >> _place >> "licences");
} forEach _gates;
_npcShops = _npcShops select { !(_x in _gates) };
if (_toBuy isNotEqualTo []) exitWith {
    (_toBuy select 0) params ["_place", "_key"];
    private _lcfg = missionConfigFile >> "CfgLicences" >> _key;
    private _lname = getText (_lcfg >> "displayName");
    private _swap = (getArray (_lcfg >> "excludes") select { _x in _owned }) apply { getText (missionConfigFile >> "CfgLicences" >> _x >> "displayName") };
    ["open", format ["Buy %1?", _lname], [
        ["Yes", { [player, _this select 0, _this select 1] remoteExecCall ["ALife_fnc_buyLicence", 2]; }, [_place, _key]],
        ["No", {}, []]
    ], format ["%1 from your %2%3", "$" + ([getNumber (_lcfg >> "price")] call BIS_fnc_numberText), ["cash", "bank"] select (getText (_lcfg >> "payment") == "bank"),
        if (_swap isEqualTo []) then { "" } else { format [". You'll lose your %1.", _swap joinString ", "] }]] call ALife_fnc_radial;
    true
};
if (_npcName != "" && { _npcShops isNotEqualTo [] || { _isReception } }) exitWith {
    if (count _npcShops == 1 && { !_isReception }) exitWith { ((_npcShops select 0) select 0) call _openShop; true };
    private _options = [];
    if (_isReception) then { _options pushBack ["Locker", { ["open", player, _this] remoteExecCall ["ALife_fnc_locker", 2]; }, _target]; };
    private _vehicleShops = _npcShops select { (_x select 1) == "vehicles" };
    { _options pushBack [_x select 2, _openShop, _x select 0]; } forEach (_npcShops select { (_x select 1) != "vehicles" });
    // Vehicle shops together on a second wheel when they'd overflow this one.
    if (count _options + count _vehicleShops <= 8) then {
        { _options pushBack [_x select 2, _openShop, _x select 0]; } forEach _vehicleShops;
    } else {
        _options pushBack ["Vehicles", { ["open", "Vehicles", _this] call ALife_fnc_radial; }, _vehicleShops apply { [_x select 2, _openShop, _x select 0] }];
    };
    ["open", if (_isReception) then { ["Police Reception", "EMS Reception"] select (_faction == "medic") } else { name _target }, _options select [0, 8],
        if (_isReception) then { "Your own locker, the same at every station" } else { "" }] call ALife_fnc_radial;
    true
};

if (!isNull _target && { _target != player } && { _target isKindOf "CAManBase" } && { player distance _target < 3.5 }
    && { (alive _target && { isPlayer _target }) || { _target getVariable ["alife_downed", false] } }) exitWith {
    ["open", _target] call ALife_fnc_personMenu;
    true
};

// A house: the one you're looking at (close up) or standing in.
private _house = objNull;
if (vehicle player == player) then {
    _house = [player] call ALife_fnc_houseAt;
    if (!isNull _house) then {
        (boundingBoxReal _house) params ["_p1", "_p2"];
        if (player distance _house > (_p1 distance _p2) / 2 + 2) then { _house = objNull; };
    };
};
if (!isNull _house && { ["open", _house] call ALife_fnc_houseMenu }) exitWith { true };

// A mine: start mining (the server checks the tool, room and area). Where
// it finds more than one thing, choose: keep everything, or only the rare
// find (the rest is left behind, so your pockets fill with what you want).
private _resource = "";
if (vehicle player == player) then {
    {
        private _cfg = _x;
        if ([player, _cfg, "zones"] call ALife_fnc_atPlace) exitWith { _resource = configName _cfg; };
    } forEach ("true" configClasses (missionConfigFile >> "CfgGathering"));
};
if (_resource != "") exitWith {
    if (!isNil "ALife_using") exitWith { true };
    private _cfg = missionConfigFile >> "CfgGathering" >> _resource;
    private _rare = getText (_cfg >> "rare");
    private _finds = (getArray (_cfg >> "finds")) select { _x isEqualTypeParams ["", 0] };
    if (_rare == "" || { count _finds < 2 }) exitWith {
        [player, _resource, "all"] remoteExecCall ["ALife_fnc_requestGather", 2];
        true
    };
    private _rareName = getText (missionConfigFile >> "CfgItems" >> _rare >> "displayName");
    private _others = ((_finds select { (_x select 0) != _rare }) apply { getText (missionConfigFile >> "CfgItems" >> (_x select 0) >> "displayName") }) joinString " and ";
    ["open", getText (_cfg >> "name"), [
        ["Mine, keep everything", { [player, _this, "all"] remoteExecCall ["ALife_fnc_requestGather", 2]; }, _resource],
        [format ["%1 only (leave the %2)", _rareName, toLower _others], { [player, _this, "rare"] remoteExecCall ["ALife_fnc_requestGather", 2]; }, _resource]
    ], "Press Windows again to stop"] call ALife_fnc_radial;
    true
};

// Nothing to interact with: your own wheel -- inventory, surrender, holster.
private _restrained = player getVariable ["alife_restrained", false];
private _surrendered = (player getVariable ["alife_surrendered", false]) || { (animationState player) == "amovpercmstpssurwnondnon" };
private _options = [["Inventory", { ["openGround"] call ALife_fnc_transfer; }, []]];
if (_surrendered) then {
    _options pushBack ["Hands down", { [] call ALife_fnc_surrender; }, []];
} else {
    if (!_restrained && { vehicle player == player }) then {
        _options pushBack ["Surrender", { [] call ALife_fnc_surrender; }, []];
        _options pushBack [["Draw weapon", "Holster weapon"] select (currentWeapon player != ""), { call ALife_fnc_holster; }, []];
    };
};
["open", "You", _options, ["", "Surrendered"] select _surrendered] call ALife_fnc_radial;
true
