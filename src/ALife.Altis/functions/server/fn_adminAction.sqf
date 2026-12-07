/*
    ALife_fnc_adminAction (server, called by the client: the admin menu)

    Every admin-menu action that touches anyone but the staff member, or
    the database. The staff member's permissions are the ones loaded with
    their character (record "staff_perms": the website's rank permissions
    and overrides, only while they're active staff -- the extension
    resolves them like the website does). Server owners (CfgALife >>
    owners[]) may do everything, including compensating themselves.
    Anything without the permission is refused and logged.

    Logged to the staff log (source 'game', posted to #staff-log): bring,
    eject, heal, freeze / unfreeze, warn, kick, ban, ban by ID, compensate,
    give item, give cash, give vehicle, give / take licence, whitelist,
    give arsenal, arsenal, god mode, invisibility, free camera, revive near
    / all, announce, time of day, weather, admin console (the code in
    full), spawn vehicle, delete vehicle.

    Arguments:
        0: OBJECT - the staff member's unit
        1: STRING - action (see ALife_fnc_admin)
        2: OBJECT - the player it's done to (objNull for self / server actions)
        3: ARRAY  - the action's arguments (reason, amount, ...)
*/

params [["_unit", objNull, [objNull]], ["_action", "", [""]], ["_target", objNull, [objNull]], ["_args", [], [[]]]];

if (!isServer || { isNull _unit }) exitWith {};
if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith {};

private _owner = owner _unit;
private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
private _uid = getPlayerUID _unit;
private _record = ALife_sessions getOrDefault [_uid, createHashMap];
private _perms = (_record getOrDefault ["staff_perms", []]) select { _x isEqualType "" };
private _me = _unit getVariable ["alife_name", name _unit];
if ((_record getOrDefault ["status", ""]) != "OK") exitWith {};
private _isOwner = _uid in getArray (missionConfigFile >> "CfgALife" >> "owners");

private _needs = switch (_action) do {
    case "bring";
    case "eject": { "game.teleport" };
    case "heal";
    case "reviveNear";
    case "reviveAll": { "game.heal" };
    case "freeze": { "game.freeze" };
    case "message";
    case "licences";
    case "staff": { "game.admin" };
    case "warn": { "game.warn" };
    case "kick": { "game.kick" };
    case "ban";
    case "banId": { "bans.issue" };
    case "compensate": { "players.compensate" };
    case "give";
    case "giveLicence";
    case "giveCash";
    case "giveCar";
    case "giveArsenal";
    case "arsenal";
    case "spawnVehicle": { "game.spawn" };
    case "god";
    case "invisible": { "game.self" };
    case "announce": { "announce.post" };
    case "freecam": { "game.spectate" };
    case "time";
    case "weather": { "server.control" };
    case "console": { "dev.tools" };
    // Police or EMS whitelisting: that department's permission.
    case "whitelist": { ["players.edit_medic", "players.edit_police"] select ((_args param [0, ""]) isEqualTo "cop") };
    case "repair";
    case "refuel";
    case "unflip";
    case "deleteVeh": { "game.vehicles" };
    default { "" };
};
if (_needs == "" || { !_isOwner && { !(_needs in _perms) } }) exitWith {
    diag_log format ["[ALife] admin: %1 (%2) tried %3 without %4", _uid, _me, _action, _needs];
    "You don't have permission for that." call _fnc_reply;
};

// What the admin menu shows about a player: [uid, faction, licences,
// [[key, value], ...]] (cash and bank for the faction they're playing,
// bounty, jail seconds, gang tag / name, police / EMS rank).
private _fnc_info = {
    params ["_who"];
    private _u = getPlayerUID _who;
    private _f = _who getVariable ["alife_faction", ""];
    private _r = ALife_sessions getOrDefault [_u, createHashMap];
    private _lic = if (_f == "") then { [] } else { (_r getOrDefault [_f + "_licence", []]) select { _x isEqualType "" } };
    [_u, _f, _lic, [
        ["cash", _r getOrDefault [([_f, "civ"] select (_f == "")) + "_cash", 0]],
        ["bank", _r getOrDefault [([_f, "civ"] select (_f == "")) + "_bank", 0]],
        ["bounty", _r getOrDefault ["civ_bounty", 0]],
        ["jail", _r getOrDefault ["civ_jail", 0]],
        ["gang", _r getOrDefault ["gang_tag", ""]],
        ["gangName", _r getOrDefault ["gang_name", ""]],
        ["rank", switch (_f) do { case "cop": { _r getOrDefault ["cop_rank", ""] }; case "medic": { _r getOrDefault ["medic_rank", ""] }; default { "" }; }]
    ]]
};

// The player it's done to.
private _theirUid = if (isNull _target) then { "" } else { getPlayerUID _target };
private _them = if (isNull _target) then { "" } else { _target getVariable ["alife_name", name _target] };
private _targeted = _action in ["bring", "heal", "freeze", "message", "warn", "kick", "ban", "compensate", "give", "giveCash", "giveCar", "giveLicence",
    "giveArsenal", "whitelist", "eject", "licences"];
if (_targeted && { _theirUid == "" }) exitWith { "That player has left." call _fnc_reply; };
// Staff moving people around (bring, teleports): not cheats.
["grace", _unit, 30] call ALife_fnc_anticheat;
if (!isNull _target) then { ["grace", _target, 30] call ALife_fnc_anticheat; };
// The first argument is the reason / message for most actions; vehicle
// actions send the vehicle there instead.
private _reason = _args param [0, ""];
if !(_reason isEqualType "") then { _reason = ""; };
_reason = (_reason splitString "<>") joinString "";
if (count _reason > 300) then { _reason = _reason select [0, 300]; };
// Off the server: they see why for a few seconds, then a real kick
// (serverCommand "#kick" with the server's command password, which the
// Server Manager gives the extension). Without the password, their own
// machine ends the mission instead (ALife_fnc_adminApply "kick").
private _fnc_kick = {
    params ["_who", "_why"];
    ["kick", _me, _why] remoteExecCall ["ALife_fnc_adminApply", owner _who];
    [_who] spawn {
        params ["_who"];
        sleep 5;
        if (isNull _who) exitWith {};
        private _pw = ["server", ["password"]] call ALife_fnc_extension;
        if (_pw select [0, 6] == "ERROR:") exitWith { diag_log "[ALife] kick: no server command password -- the player's own machine ends the mission"; };
        if !(_pw serverCommand format ["#kick %1", getPlayerID _who]) then { diag_log "[ALife] kick: serverCommand #kick was refused"; };
    };
};
// Revive a downed player where they fell, like a medic would (no medkit).
private _fnc_revive = {
    params ["_who"];
    private _patient = owner _who;
    if (_patient <= 2) exitWith { false };
    _who setVariable ["alife_downed", false, true];
    if (isNil "ALife_revives") then { ALife_revives = createHashMap; };
    ALife_revives set [getPlayerUID _who, [getPosATL _who, getUnitLoadout _who, _who, "Staff"]];
    ["Staff"] remoteExecCall ["ALife_fnc_revived", _patient];
    true
};
// The ban lengths the menu offers (minutes; 0 = permanent).
private _fnc_banLength = {
    switch (_this) do { case 0: { "permanently" }; case 60: { "for 1 hour" }; case 1440: { "for 1 day" }; default { format ["for %1 days", _this / 1440] }; }
};
// The staff log (and #staff-log).
private _fnc_log = {
    params ["_logAction", ["_logReason", ""], ["_after", ""]];
    private _r = ["admin", ["log", _uid, _theirUid, _logAction, _logReason, _after]] call ALife_fnc_extension;
    if (_r != "OK") then { diag_log format ["[ALife] admin log %1 failed: %2", _logAction, _r]; };
};

switch (_action) do {
    case "bring": {
        ["bring", _me, getPosATL _unit] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        ["game.bring", format ["to %1", mapGridPosition _unit]] call _fnc_log;
        format ["Brought %1 to you.", _them] call _fnc_reply;
    };

    case "heal": {
        if (alive _target) exitWith {
            ["heal", _target, 1, true] remoteExecCall ["ALife_fnc_itemUsed", owner _target];
            ["game.heal"] call _fnc_log;
            [format ["Healed %1.", _them], "success"] call _fnc_reply;
        };
        // Downed: revive them where they fell.
        if !(_target getVariable ["alife_downed", false]) exitWith { "They can't be revived." call _fnc_reply; };
        if !([_target] call _fnc_revive) exitWith { "They've left the server." call _fnc_reply; };
        ["game.heal", "revived"] call _fnc_log;
        [format ["Revived %1.", _them], "success"] call _fnc_reply;
    };

    case "freeze": {
        private _frozen = !(_target getVariable ["alife_frozen", false]);
        _target setVariable ["alife_frozen", _frozen, true];
        ["freeze", _me, _frozen] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        [["game.unfreeze", "game.freeze"] select _frozen] call _fnc_log;
        [format ["%1 %2.", _them, ["unfrozen", "frozen"] select _frozen], "success"] call _fnc_reply;
    };

    case "message": {
        ["message", _me, _reason] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        [format ["Sent to %1.", _them], "success"] call _fnc_reply;
    };

    case "warn": {
        ["warn", _me, _reason] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        ["game.warn", _reason] call _fnc_log;
        [format ["Warned %1.", _them], "success"] call _fnc_reply;
    };

    case "kick": {
        private _r = ["admin", ["kick", _uid, _theirUid, _reason]] call ALife_fnc_extension;
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin kick log failed: %1", _r]; "The kick wasn't recorded. Try again." call _fnc_reply; };
        [_target, format ["Kicked: %1", _reason]] call _fnc_kick;
        [format ["Kicked %1.", _them], "success"] call _fnc_reply;
    };

    case "ban": {
        private _minutes = _args param [1, 1440, [0]];
        if (!(_minutes in [0, 60, 1440, 4320, 10080, 43200])) exitWith {};
        if (_minutes == 0 && { !_isOwner } && { !("bans.permanent" in _perms) }) exitWith { "Permanent bans need bans.permanent." call _fnc_reply; };
        private _r = ["admin", ["ban", _uid, _theirUid, str _minutes, _reason]] call ALife_fnc_extension;
        if (_r == "ALREADY") exitWith { format ["%1 is already banned.", _them] call _fnc_reply; };
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin ban failed: %1", _r]; "The ban didn't save. Try again." call _fnc_reply; };
        private _length = _minutes call _fnc_banLength;
        [_target, format ["Banned %1: %2", _length, _reason]] call _fnc_kick;
        [format ["Banned %1 %2.", _them, _length], "success"] call _fnc_reply;
    };

    case "banId": {
        // By Steam64 ID: whether or not they're online (kicked if they are).
        private _minutes = _args param [1, 1440, [0]];
        private _banUid = _args param [2, "", [""]];
        if (count _banUid != 17 || { (_banUid splitString "0123456789") isNotEqualTo [] }) exitWith { "That isn't a Steam64 ID (17 digits)." call _fnc_reply; };
        if (_reason == "") exitWith { "Type a reason first." call _fnc_reply; };
        if (!(_minutes in [0, 60, 1440, 4320, 10080, 43200])) exitWith {};
        if (_minutes == 0 && { !_isOwner } && { !("bans.permanent" in _perms) }) exitWith { "Permanent bans need bans.permanent." call _fnc_reply; };
        if (_banUid == _uid) exitWith { "You can't ban yourself." call _fnc_reply; };
        private _r = ["admin", ["ban", _uid, _banUid, str _minutes, _reason]] call ALife_fnc_extension;
        if (_r == "ALREADY") exitWith { format ["%1 is already banned.", _banUid] call _fnc_reply; };
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin ban by ID failed: %1", _r]; "The ban didn't save. Try again." call _fnc_reply; };
        private _length = _minutes call _fnc_banLength;
        private _i = allPlayers findIf { getPlayerUID _x == _banUid };
        private _who = _banUid;
        if (_i >= 0) then {
            _who = (allPlayers select _i) getVariable ["alife_name", name (allPlayers select _i)];
            [allPlayers select _i, format ["Banned %1: %2", _length, _reason]] call _fnc_kick;
        };
        [format ["Banned %1 %2.", _who, _length], "success"] call _fnc_reply;
    };

    case "compensate": {
        private _amount = round (_args param [1, 0, [0]]);
        private _account = _args param [2, "civ", [""]];
        if (_amount < 1 || { _amount > 100000000 } || { !(_account in ["civ", "cop", "medic"]) }) exitWith { "Enter an amount ($1 or more)." call _fnc_reply; };
        if (_amount > 10000 && { !_isOwner } && { !("players.compensate_large" in _perms) }) exitWith { "Over $10,000 needs players.compensate_large." call _fnc_reply; };
        if (_theirUid == _uid && { !_isOwner }) exitWith { "You can't compensate yourself." call _fnc_reply; };
        private _r = ["admin", ["compensate", _uid, _theirUid, _account, str _amount, _reason, ["", "self"] select (_theirUid == _uid)]] call ALife_fnc_extension;
        if (_r == "NO_ACCOUNT") exitWith { format ["%1 has no %2 bank account yet.", _them, _account] call _fnc_reply; };
        if (_r select [0, 3] != "OK:") exitWith { diag_log format ["[ALife] admin compensate failed: %1", _r]; "The compensation didn't go through." call _fnc_reply; };
        // Their cached balance follows the ledger.
        private _theirRecord = ALife_sessions getOrDefault [_theirUid, createHashMap];
        _theirRecord set [_account + "_bank", parseNumber (_r select [3])];
        [_target] call ALife_fnc_requestPhoneData;
        [format ["Staff paid $%1 into your %2 bank account: %3", [_amount] call BIS_fnc_numberText, _account, _reason], "success", "Compensation"] remoteExecCall ["ALife_fnc_notify", owner _target];
        [format ["Paid %1 $%2.", _them, [_amount] call BIS_fnc_numberText], "success"] call _fnc_reply;
    };

    case "give": {
        private _class = _args param [0, "", [""]];
        private _qty = round (_args param [1, 1, [0]]);
        if (!isClass (missionConfigFile >> "CfgItems" >> _class) || { _qty < 1 } || { _qty > 100 }) exitWith { "Pick an item and a quantity (1-100)." call _fnc_reply; };
        private _faction = _target getVariable ["alife_faction", ""];
        if (_faction == "" || { !([_theirUid, _faction, _class, _qty] call ALife_fnc_itemsChange) }) exitWith { "Couldn't give that (are they spawned?)." call _fnc_reply; };
        private _name = getText (missionConfigFile >> "CfgItems" >> _class >> "displayName");
        ["game.give_item", format ["%1 x%2", _name, _qty], format ['{"item": "%1", "qty": %2}', _class, _qty]] call _fnc_log;
        [_target] call ALife_fnc_requestPhoneData;
        [format ["Staff gave you %1 x%2.", _name, _qty], "success"] remoteExecCall ["ALife_fnc_notify", owner _target];
        [format ["Gave %1 %2 x%3.", _them, _name, _qty], "success"] call _fnc_reply;
    };

    case "giveCash": {
        // Cash in hand, for the faction they're playing (a delta save with
        // a one-off token, like any other cash change).
        private _amount = round (_args param [1, 0, [0]]);
        if (_amount < 1 || { _amount > 1000000 }) exitWith { "Enter an amount ($1 - $1,000,000)." call _fnc_reply; };
        private _faction = _target getVariable ["alife_faction", ""];
        if (_faction == "") exitWith { "They need to be spawned in." call _fnc_reply; };
        private _token = format ["admincash-%1-%2-%3", _theirUid, round (diag_tickTime * 1000), floor random 1e6];
        private _r = ["save", [_theirUid, _faction + "_cash", str _amount, _token]] call ALife_fnc_extension;
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin give cash failed: %1", _r]; "That didn't save. Try again." call _fnc_reply; };
        private _theirRecord = ALife_sessions getOrDefault [_theirUid, createHashMap];
        _theirRecord set [_faction + "_cash", (_theirRecord getOrDefault [_faction + "_cash", 0]) + _amount];
        ["game.give_cash", format ["$%1 %2 cash%3", [_amount] call BIS_fnc_numberText, _faction, ["", ": " + _reason] select (_reason != "")],
            format ['{"faction": "%1", "amount": %2}', _faction, _amount]] call _fnc_log;
        [_target] call ALife_fnc_requestPhoneData;
        if (_target != _unit) then { [format ["Staff gave you $%1 cash.", [_amount] call BIS_fnc_numberText], "success"] remoteExecCall ["ALife_fnc_notify", owner _target]; };
        [format ["Gave %1 $%2 cash.", _them, [_amount] call BIS_fnc_numberText], "success"] call _fnc_reply;
    };

    case "licences": {
        // For the admin menu: what it shows about them (_fnc_info).
        ["licences", [_target] call _fnc_info] remoteExecCall ["ALife_fnc_admin", _owner];
    };

    case "staff": {
        // For the admin menu: the staff online (active staff with
        // permissions, and server owners). Only staff are told.
        private _owners = getArray (missionConfigFile >> "CfgALife" >> "owners");
        private _uids = (allPlayers apply { getPlayerUID _x }) select {
            _x in _owners || { (((ALife_sessions getOrDefault [_x, createHashMap]) getOrDefault ["staff_perms", []]) select { _x isEqualType "" }) isNotEqualTo [] }
        };
        ["staff", _uids] remoteExecCall ["ALife_fnc_admin", _owner];
    };

    case "giveLicence": {
        // Their licences for the faction they're playing: given, or taken
        // away if they already have it.
        private _licence = _args param [0, "", [""]];
        private _cfg = missionConfigFile >> "CfgLicences" >> _licence;
        if (!isClass _cfg) exitWith { "Pick a licence." call _fnc_reply; };
        private _faction = _target getVariable ["alife_faction", ""];
        if (_faction == "") exitWith { "They need to be spawned in." call _fnc_reply; };
        private _theirRecord = ALife_sessions getOrDefault [_theirUid, createHashMap];
        private _key = _faction + "_licence";
        private _licences = (_theirRecord getOrDefault [_key, []]) select { _x isEqualType "" };
        private _name = getText (_cfg >> "displayName");
        private _take = _licence in _licences;
        if (_take) then { _licences = _licences - [_licence]; } else { _licences pushBack _licence; };
        private _r = ["save", [_theirUid, _key, str _licences, "-"]] call ALife_fnc_extension;
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin give licence failed: %1", _r]; "That didn't save. Try again." call _fnc_reply; };
        _theirRecord set [_key, _licences];
        [["game.give_licence", "game.take_licence"] select _take, format ["%1 (%2)", _name, _faction], format ['{"licence": "%1", "faction": "%2"}', _licence, _faction]] call _fnc_log;
        [_target] call ALife_fnc_requestPhoneData;
        ["licences", [_target] call _fnc_info] remoteExecCall ["ALife_fnc_admin", _owner];
        if (_target != _unit) then { [format [["Staff gave you the %1.", "Staff took away your %1."] select _take, _name], ["success", "warning"] select _take] remoteExecCall ["ALife_fnc_notify", owner _target]; };
        [format [["Gave %1 the %2.", "Took the %2 off %1."] select _take, _them, _name], "success"] call _fnc_reply;
    };

    case "giveCar": {
        // A vehicle their side's shops sell (for the faction they're
        // playing), free: recorded as theirs, then either put next to them
        // (locked, like a bought one) or straight into their garage.
        private _class = _args param [0, "", [""]];
        private _near = (_args param [1, "near", [""]]) != "garage";
        private _faction = _target getVariable ["alife_faction", ""];
        if (_faction == "") exitWith { "They need to be spawned in." call _fnc_reply; };
        private _sold = ("true" configClasses (missionConfigFile >> "CarShops")) findIf {
            getText (_x >> "side") == _faction && { (([_x, "vehicles"] call ALife_fnc_shopRows) findIf { (_x param [0, ""]) == _class }) >= 0 }
        };
        private _name = getText (configFile >> "CfgVehicles" >> _class >> "displayName");
        if (_sold < 0) exitWith { format ["No %1 shop sells the %2.", _faction, [_name, _class] select (_name == "")] call _fnc_reply; };
        private _added = ["vehicle", ["add", _theirUid, _faction, _class, "0", ""]] call ALife_fnc_extension;
        if (_added select [0, 3] != "OK:") exitWith { diag_log format ["[ALife] admin give car failed: %1", _added]; "That didn't save. Try again." call _fnc_reply; };
        private _parts = _added splitString ":";
        private _plate = _parts param [2, ""];
        if (_near) then {
            // A clear spot near them (the vehicle's size), facing their way.
            private _spot = (getPosATL _target) findEmptyPosition [6, 60, _class];
            if (_spot isEqualTo []) then { _spot = _target getRelPos [10, 0]; };
            [_class, [_spot, getDir _target], _theirUid, _parts select 1, _plate, ""] call ALife_fnc_vehicleSpawn;
        } else {
            private _r = ["vehicle", ["status", _parts select 1, "garaged"]] call ALife_fnc_extension;
            if (_r != "OK") then { diag_log format ["[ALife] admin give car: status garaged failed: %1", _r]; };
        };
        private _where = ["in their garage", "next to them"] select _near;
        ["game.give_vehicle", format ["%1 (%2, plate %3, %4)", _name, _faction, _plate, _where], format ['{"class": "%1", "faction": "%2"}', _class, _faction]] call _fnc_log;
        if (_target != _unit) then {
            [format [["Staff gave you a %1. It's in your garage.", "Staff gave you a %1. It's next to you, locked: press U near it to unlock."] select _near, _name], "success"] remoteExecCall ["ALife_fnc_notify", owner _target];
        };
        [format ["Gave %1 a %2 (%3).", _them, _name, _where], "success"] call _fnc_reply;
    };

    case "whitelist": {
        // Police / EMS level (0 takes it away). Used from their next spawn.
        private _dept = _args param [0, "", [""]];
        private _level = round (_args param [1, -1, [0]]);
        if (!(_dept in ["cop", "medic"]) || { _level < 0 } || { _level > 20 }) exitWith { "Pick a department and a level." call _fnc_reply; };
        private _key = _dept + "_level";
        private _r = ["save", [_theirUid, _key, str _level, "-"]] call ALife_fnc_extension;
        if (_r != "OK") exitWith { diag_log format ["[ALife] admin whitelist failed: %1", _r]; "That didn't save. Try again." call _fnc_reply; };
        (ALife_sessions getOrDefault [_theirUid, createHashMap]) set [_key, _level];
        private _deptName = ["EMS", "Police"] select (_dept == "cop");
        ["game.whitelist", format ["%1 level %2", _deptName, _level], format ['{"faction": "%1", "level": %2}', _dept, _level]] call _fnc_log;
        [_target] call ALife_fnc_requestPhoneData;
        if (_target != _unit) then {
            [[format ["Staff set your %1 level to %2.", _deptName, _level], format ["Staff removed your %1 whitelisting.", _deptName]] select (_level == 0), "info"] remoteExecCall ["ALife_fnc_notify", owner _target];
        };
        [format ["%1: %2 level %3.", _them, _deptName, _level], "success"] call _fnc_reply;
    };

    case "giveArsenal": {
        // The full arsenal, once. What they take isn't flagged as gear no
        // shop sells (for this life).
        _target setVariable ["alife_acArsenal", true];
        ["arsenal", _me, true] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        ["game.give_arsenal"] call _fnc_log;
        [format ["Opened the arsenal for %1.", _them], "success"] call _fnc_reply;
    };

    case "reviveAll": {
        // Every downed player on the server, where they fell.
        private _n = 0;
        { if ([_x] call _fnc_revive) then { _n = _n + 1; }; } forEach (allPlayers select { _x getVariable ["alife_downed", false] });
        ["game.revive_all", format ["%1 player(s)", _n]] call _fnc_log;
        [format ["Revived %1 player(s).", _n], ["info", "success"] select (_n > 0)] call _fnc_reply;
    };

    case "eject": {
        if (vehicle _target == _target) exitWith { format ["%1 isn't in a vehicle.", _them] call _fnc_reply; };
        ["eject", _me, true] remoteExecCall ["ALife_fnc_adminApply", owner _target];
        ["game.eject", getText (configFile >> "CfgVehicles" >> typeOf vehicle _target >> "displayName")] call _fnc_log;
        [format ["Ejected %1.", _them], "success"] call _fnc_reply;
    };

    case "weather": {
        // For everyone, straight away: [overcast, rain, fog, lightning].
        private _preset = _args param [0, "", [""]];
        private _w = switch (_preset) do {
            case "clear": { [0, 0, 0, 0] };
            case "cloudy": { [0.6, 0, 0, 0] };
            case "rain": { [0.85, 0.6, 0.05, 0.2] };
            case "storm": { [1, 1, 0.1, 1] };
            case "fog": { [0.4, 0, 0.6, 0] };
            default { [] };
        };
        if (_w isEqualTo []) exitWith {};
        ["weather", _me, _w] call ALife_fnc_adminApply;
        ["weather", _me, _w] remoteExecCall ["ALife_fnc_adminApply", -2];
        ["game.weather", _preset] call _fnc_log;
        [format ["Weather: %1.", _preset], "success"] call _fnc_reply;
    };

    case "reviveNear": {
        // Everyone within 50 m: the downed revived, the hurt healed.
        private _n = 0;
        {
            if (_x getVariable ["alife_downed", false]) then {
                if ([_x] call _fnc_revive) then { _n = _n + 1; };
            } else {
                if (alive _x && { damage _x > 0 }) then {
                    ["heal", _x, 1, true] remoteExecCall ["ALife_fnc_itemUsed", owner _x];
                    _n = _n + 1;
                };
            };
        } forEach (allPlayers select { _x != _unit && { _x distance _unit < 50 } });
        ["game.revive_near", format ["%1 player(s) within 50 m", _n]] call _fnc_log;
        [format ["Revived / healed %1 player(s) near you.", _n], ["info", "success"] select (_n > 0)] call _fnc_reply;
    };

    case "time": {
        // Time of day, for everyone (on the hour).
        private _hour = round (_args param [0, -1, [0]]);
        if (_hour < 0 || { _hour > 23 }) exitWith {};
        private _date = date;
        _date set [3, _hour];
        _date set [4, 0];
        setDate _date;
        ["time", _me, _date] remoteExecCall ["ALife_fnc_adminApply", 0];
        private _at = format ["%1%2:00", ["", "0"] select (_hour < 10), _hour];
        ["game.time", _at] call _fnc_log;
        [format ["Time set to %1.", _at], "success"] call _fnc_reply;
    };

    case "console": {
        // Code typed in the admin console: logged in full, then run here
        // ("server") or on the staff member's own machine ("local", where
        // the menu runs it after this).
        private _code = _args param [0, "", [""]];
        private _where = _args param [1, "", [""]];
        if (_code == "" || { count _code > 4000 } || { !(_where in ["local", "server"]) }) exitWith {};
        ["game.console", format ["%1: %2", _where, _code]] call _fnc_log;
        diag_log format ["[ALife] admin console (%1) by %2 (%3): %4", _where, _uid, _me, _code];
        if (_where == "server") then {
            private _result = call compile _code;
            private _text = if (isNil "_result") then { "nothing" } else { str _result };
            [format ["Server: %1", (_text select [0, 300]) call { (_this splitString "<>&") joinString "" }], "info"] call _fnc_reply;
        };
    };

    case "freecam": { ["game.freecam"] call _fnc_log; };

    case "arsenal": { ["game.arsenal"] call _fnc_log; };

    case "god": { ["game.godmode"] call _fnc_log; };

    case "invisible": {
        private _hide = !isObjectHidden _unit;
        _unit hideObjectGlobal _hide;
        if (_hide) then { ["game.invisible"] call _fnc_log; };
        [format ["Invisible %1.", ["off", "on"] select _hide], "info"] call _fnc_reply;
    };

    case "announce": {
        ["announce", _me, _reason] remoteExecCall ["ALife_fnc_adminApply", 0];
        ["game.announce", _reason] call _fnc_log;
    };

    case "spawnVehicle": {
        private _class = _args param [0, "", [""]];
        private _cfg = configFile >> "CfgVehicles" >> _class;
        if (!isClass _cfg || { getNumber (_cfg >> "scope") < 2 } || { !(_class isKindOf "LandVehicle" || { _class isKindOf "Air" } || { _class isKindOf "Ship" }) }) exitWith {
            format ["%1 isn't a vehicle class.", _class] call _fnc_reply;
        };
        private _pos = _unit modelToWorld [0, 8, 0];
        private _vehicle = createVehicle [_class, [_pos select 0, _pos select 1, 0], [], 0, "NONE"];
        _vehicle setDir getDir _unit;
        ["game.spawn_vehicle", getText (_cfg >> "displayName"), format ['{"class": "%1"}', _class]] call _fnc_log;
        [format ["Spawned a %1.", getText (_cfg >> "displayName")], "success"] call _fnc_reply;
    };

    case "repair";
    case "refuel";
    case "deleteVeh": {
        private _vehicle = _args param [0, objNull, [objNull]];
        if (isNull _vehicle || { _unit distance _vehicle > 50 }) exitWith { "Get closer to the vehicle." call _fnc_reply; };
        private _name = getText (configFile >> "CfgVehicles" >> typeOf _vehicle >> "displayName");
        switch (_action) do {
            case "repair": { _vehicle setDamage 0; [format ["Repaired the %1.", _name], "success"] call _fnc_reply; };
            case "unflip": {
                if (!(_vehicle isKindOf "LandVehicle")) exitWith { "Only cars, trucks and the like can be unflipped." call _fnc_reply; };
                if ((vectorUp _vehicle select 2) >= 0.5) exitWith { format ["The %1 isn't flipped.", _name] call _fnc_reply; };
                if (local _vehicle) then { ["unflip", _vehicle] call ALife_fnc_vehicleApply; } else { ["unflip", _vehicle] remoteExecCall ["ALife_fnc_vehicleApply", _vehicle]; };
                [format ["Unflipping the %1.", _name], "success"] call _fnc_reply;
            };
            case "refuel": {
                if (local _vehicle) then { _vehicle setFuel 1; } else { ["fuel", _vehicle, 1] remoteExecCall ["ALife_fnc_itemUsed", _vehicle]; };
                [format ["Refuelled the %1.", _name], "success"] call _fnc_reply;
            };
            case "deleteVeh": {
                if ((crew _vehicle) findIf { isPlayer _x } >= 0) exitWith { "Someone's in it." call _fnc_reply; };
                ["game.vehicle_delete", format ["%1 %2", _name, _vehicle getVariable ["alife_plate", ""]],
                    format ['{"class": "%1", "owner": "%2"}', typeOf _vehicle, _vehicle getVariable ["alife_owner", ""]]] call _fnc_log;
                deleteVehicle _vehicle;
                [format ["Deleted the %1.", _name], "success"] call _fnc_reply;
            };
        };
    };
};
