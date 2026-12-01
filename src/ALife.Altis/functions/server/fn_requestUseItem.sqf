/*
    ALife_fnc_requestUseItem (server, called by the client)

    A player finished using a virtual item (ALife_fnc_useItem). Checks it
    again -- spawned, alive, the item has a `use`, the vehicle is close and
    needs it -- uses one up (ALife_fnc_itemsChange) and applies it:

      consume / heal  their health (and stamina), on their machine
      repair          the vehicle, fully
      refuel          + `fuel` of a tank, where the vehicle is local
      lockpick        unlocked with `chance`; the lockpick is used up either way

    Arguments:
        0: OBJECT - the player's unit
        1: STRING - item class (CfgItems)
        2: OBJECT - the vehicle (repair / refuel / lockpick), else objNull
        3: ARRAY  - place: where it goes (positionATL, chosen in
                    ALife_fnc_placeMode); [] = 2 m in front of them
        4: NUMBER - place: its direction (-1 = the way they face)
*/

params [["_unit", objNull, [objNull]], ["_class", "", [""]], ["_target", objNull, [objNull]], ["_at", [], [[]]], ["_dir", -1, [0]]];

if (!isServer || { isNull _unit }) exitWith {};
if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith {};

private _owner = owner _unit;
private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
private _uid = getPlayerUID _unit;
private _record = ALife_sessions getOrDefault [_uid, createHashMap];
private _faction = _unit getVariable ["alife_faction", ""];
private _cfg = missionConfigFile >> "CfgItems" >> _class;
private _use = getText (_cfg >> "use");
private _name = getText (_cfg >> "displayName");

if ((_record getOrDefault ["status", ""]) != "OK" || { _faction == "" } || { !alive _unit } || { _unit getVariable ["alife_downed", false] }) exitWith {};
if (!isClass _cfg || { !(_use in ["consume", "heal", "repair", "refuel", "lockpick", "place"]) }) exitWith {};
// Placeables: the police only, and a cap per player (CfgALife >> Placeables).
if (_use == "place") then {
    if (_faction != "cop") exitWith { _use = ""; "Only the police can put those down." call _fnc_reply; };
    if (vehicle _unit != _unit) exitWith { _use = ""; "Get out of the vehicle first." call _fnc_reply; };
    if (isNil "ALife_placed") then { ALife_placed = []; };
    ALife_placed = ALife_placed select { !isNull _x };
    if (({ (_x getVariable ["alife_placed", []]) param [0, ""] == _uid } count ALife_placed) >= getNumber (missionConfigFile >> "CfgALife" >> "Placeables" >> "max")) exitWith {
        _use = ""; "You've put down as many as you can. Pick some up first." call _fnc_reply;
    };
    if (_use != "" && { _at isNotEqualTo [] }) then {
        if (!(_at isEqualTypeArray [0, 0, 0]) || { _unit distance2D _at > getNumber (missionConfigFile >> "CfgALife" >> "Placeables" >> "placeRange") + 2 } || { surfaceIsWater _at }) then {
            _use = ""; "It can't go there." call _fnc_reply;
        };
    };
};
if (_use == "") exitWith {};

private _onVehicle = _use in ["repair", "refuel", "lockpick"];
if (_onVehicle && { isNull _target || { !alive _target } || { !(_target isKindOf "AllVehicles") } || { _target isKindOf "Man" } || { _unit distance _target > 10 } }) exitWith {
    "Stand next to a vehicle to use that." call _fnc_reply;
};
private _refuse = switch (_use) do {
    case "refuel": { ["", "It's already full."] select (fuel _target > 0.99) };
    case "lockpick": { ["", "It isn't locked."] select (locked _target < 2) };
    default { "" };
};
if (_refuse != "") exitWith { _refuse call _fnc_reply; };

// Skill perks (CfgPerks): Thrifty may save the toolkit on a repair.
private _perks = _record getOrDefault ["perks", createHashMap];
private _kept = _use == "repair" && { random 100 < ([_perks, "thrifty"] call ALife_fnc_perkValue) };
private _have = createHashMapFromArray ((_record getOrDefault [_faction + "_items", []]) select { _x isEqualTypeParams ["", 0] });
if (_kept && { (_have getOrDefault [_class, 0]) < 1 }) then { _kept = false; };
if (!_kept && { !([_uid, _faction, _class, -1] call ALife_fnc_itemsChange) }) exitWith {
    format ["You don't have a %1.", _name] call _fnc_reply;
};

private _vehName = if (isNull _target) then { "" } else { getText (configFile >> "CfgVehicles" >> typeOf _target >> "displayName") };
private _message = "";
switch (_use) do {
    case "consume";
    case "heal": {
        // Field Medic: healing items heal more (eating and drinking don't change).
        private _heal = getNumber (_cfg >> "heal");
        if (_use == "heal") then {
            _heal = (_heal * (1 + ([_perks, "fieldMedic"] call ALife_fnc_perkValue) / 100)) min 1;
            ["xp", _unit, "medical", 5] call ALife_fnc_skills;
        };
        // Fresh Produce (Farming perk): crops and farm products fill you up more.
        private _fill = [1, 1 + ([_perks, "freshProduce"] call ALife_fnc_perkValue) / 100] select (getNumber (_cfg >> "produce") == 1);
        ["heal", _unit, _heal, getNumber (_cfg >> "energy") == 1, round (getNumber (_cfg >> "food") * _fill), round (getNumber (_cfg >> "water") * _fill)] remoteExecCall ["ALife_fnc_itemUsed", _owner];
        _message = ["You feel better.", format ["You had the %1.", _name]] select (_use == "consume");
    };
    case "repair": {
        _target setDamage 0;
        _message = format ["Repaired the %1.%2", _vehName, ["", " Your toolkit held up (Thrifty)."] select _kept];
        ["xp", _unit, "mechanic", 25] call ALife_fnc_skills;
    };
    case "refuel": {
        // Extra Can: perRank % more of a tank per rank, on top of the can's own.
        private _amount = getNumber (_cfg >> "fuel") + ([_perks, "extraCan"] call ALife_fnc_perkValue) / 100;
        ["xp", _unit, "mechanic", 10] call ALife_fnc_skills;
        if (local _target) then { _target setFuel ((fuel _target + _amount) min 1); } else { ["fuel", _target, _amount] remoteExecCall ["ALife_fnc_itemUsed", _target]; };
        _message = format ["Refuelled the %1.", _vehName];
    };
    case "place": {
        private _pos = if (_at isEqualTo []) then { _unit modelToWorld [0, 2, 0] } else { _at };
        private _object = createVehicle [getText (_cfg >> "object"), [_pos select 0, _pos select 1, 0], [], 0, "CAN_COLLIDE"];
        _object setDir ([_dir, getDir _unit] select (_dir < 0));
        _object setPosATL [_pos select 0, _pos select 1, 0];
        _object allowDamage false;
        _object setVariable ["alife_placed", [_uid, _class], true]; // who, and what it goes back to
        if (isNil "ALife_placed") then { ALife_placed = []; };
        ALife_placed pushBack _object;
        if (getNumber (_cfg >> "spikes") == 1) then { [_object] call ALife_fnc_placeables; };
        _object spawn {
            sleep getNumber (missionConfigFile >> "CfgALife" >> "Placeables" >> "lifetime");
            if (!isNull _this) then { deleteVehicle _this; };
        };
        _message = format ["Put down the %1. Windows on it to move it or pick it up.", _name];
    };
    case "lockpick": {
        if (random 1 < getNumber (_cfg >> "chance")) then {
            if (local _target) then { _target lock 0; } else { [_target, 0] remoteExecCall ["ALife_fnc_vehicleLockApply", _target]; };
            _message = format ["You picked the lock of the %1.", _vehName];
        } else {
            _message = "The lockpick broke.";
        };
    };
};

diag_log format ["[ALife] %1 used %2 (%3) on %4", _uid, _class, _use, [_target, typeOf _target] select (!isNull _target)];
[_message, ["success", "warning"] select (_message == "The lockpick broke.")] call _fnc_reply;
[_unit] call ALife_fnc_requestPhoneData;
