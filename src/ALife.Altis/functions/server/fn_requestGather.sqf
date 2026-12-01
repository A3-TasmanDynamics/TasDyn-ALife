/*
    ALife_fnc_requestGather (server, called by the client: Windows in a mine
    or an orchard)

    Mining and picking (CfgResources.hpp >> CfgGathering: each place names
    its verb, look and perks). One request starts it; the
    server then keeps swinging until the player stops (Windows again), walks
    out of the mine, dies, is restrained, drops the tool, or has no room:

      - every swing takes the mine's `time` (less with Quick Hands); the
        player sees a progress bar (ALife_fnc_resourceProgress);
      - it finds ONE thing, picked from finds[] by chance -- the rare find
        more often with Prospector -- and sometimes two (Lucky Strike);
      - "rare" mode keeps only the rare find and leaves the rest;
      - every swing earns skill XP (ALife_fnc_skills "xp"): more for the
        rare find.

    Arguments:
        0: OBJECT - the player's unit
        1: STRING - CfgGathering class ("" when stopping)
        2: STRING - "all" (keep everything), "rare" (only the rare find),
                    or "stop"
*/

params [["_unit", objNull, [objNull]], ["_resource", "", [""]], ["_mode", "all", [""]]];

if (!isServer || { isNull _unit }) exitWith {};
if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith {};

private _owner = owner _unit;
private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
private _uid = getPlayerUID _unit;
if (isNil "ALife_busy") then { ALife_busy = createHashMap; };     // uid -> true while gathering / processing
if (isNil "ALife_mining") then { ALife_mining = createHashMap; }; // uid -> false once they ask to stop

if (_mode == "stop") exitWith {
    if (_uid in ALife_mining) then { ALife_mining set [_uid, false]; };
};

private _record = ALife_sessions getOrDefault [_uid, createHashMap];
private _faction = _unit getVariable ["alife_faction", ""];
private _cfg = missionConfigFile >> "CfgGathering" >> _resource;

if ((_record getOrDefault ["status", ""]) != "OK" || { !alive _unit } || { _faction == "" } || { !isClass _cfg }) exitWith {};
if (_unit getVariable ["alife_restrained", false]) exitWith {};
if (ALife_busy getOrDefault [_uid, false]) exitWith {};

private _fnc_inZone = { [_unit, _cfg, "zones"] call ALife_fnc_atPlace };
if !(call _fnc_inZone) exitWith { "You're not at a mine or an orchard." call _fnc_reply; };

private _fnc_items = { createHashMapFromArray ((_record getOrDefault [_faction + "_items", []]) select { _x isEqualTypeParams ["", 0] }) };
private _tool = getText (_cfg >> "tool");
private _fnc_hasTool = { _tool == "" || { ((call _fnc_items) getOrDefault [_tool, 0]) > 0 } };
if !(call _fnc_hasTool) exitWith {
    format ["You need a %1.", getText (missionConfigFile >> "CfgItems" >> _tool >> "displayName")] call _fnc_reply;
};

// What each swing can find, as weights for selectRandomWeighted (a flat
// [item, weight, item, weight, ...] list). Prospector raises the rare
// find's share by perRank % per rank.
private _perks = _record getOrDefault ["perks", createHashMap];
private _rare = getText (_cfg >> "rare");
// This place's perks (CfgGathering speedPerk / doublePerk / rarePerk).
private _fnc_perk = { [_perks, getText (_cfg >> _this)] call ALife_fnc_perkValue };
private _rareBoost = 1 + ("rarePerk" call _fnc_perk) / 100;
private _weights = [];
{
    if (_x isEqualTypeParams ["", 0]) then {
        _x params ["_item", "_chance"];
        _weights append [_item, [_chance, _chance * _rareBoost] select (_item == _rare)];
    };
} forEach getArray (_cfg >> "finds");
if (_weights isEqualTo []) exitWith {};
private _keepAll = _mode != "rare" || { _rare == "" };

private _speed = 1 - ("speedPerk" call _fnc_perk) / 100;
private _time = (getNumber (_cfg >> "time") max 1) * (_speed max 0.25);
private _double = ("doublePerk" call _fnc_perk) / 100;
private _carry = [_perks, _unit] call ALife_fnc_carryWeight; // with Strong Back and their backpack
private _fnc_room = {
    params ["_item"];
    private _carried = [(_record getOrDefault [_faction + "_items", []]) select { _x isEqualTypeParams ["", 0] }] call ALife_fnc_itemsWeight;
    floor ((_carry - _carried) / (getNumber (missionConfigFile >> "CfgItems" >> _item >> "weight") max 1))
};
// Room for at least one of something it can keep.
private _bestRoom = selectMax ((_weights select { _x isEqualType "" && { _keepAll || { _x == _rare } } }) apply { [_x] call _fnc_room });
if (_bestRoom < 1) exitWith { "Your pockets are full." call _fnc_reply; };

ALife_busy set [_uid, true];
ALife_mining set [_uid, true];

// The look (CfgGatheringLooks, this place's `look`): a tool in the right
// hand -- made here so every player sees it -- and, with moves set, no
// kneeling work move (the client plays the moves: ALife_fnc_resourceProgress).
private _lookName = getText (_cfg >> "look");
private _look = missionConfigFile >> "CfgGatheringLooks" >> _lookName;
private _prop = objNull;
private _toolModel = getText (_look >> "tool");
if (_toolModel != "") then {
    _prop = createVehicle [_toolModel, getPosATL _unit, [], 0, "CAN_COLLIDE"];
    _prop allowDamage false;
    _prop attachTo [_unit, getArray (_look >> "offset"), getText (_look >> "memoryPoint"), true];
    _prop setVectorDirAndUp [getArray (_look >> "vectorDir"), getArray (_look >> "vectorUp")];
};
private _anim = ["AinvPknlMstpSnonWnonDnon_medic0", ""] select ((getArray (_look >> "moves")) isNotEqualTo []);
private _verb = [getText (_cfg >> "verb"), "Mining"] select (getText (_cfg >> "verb") == "");
["mining", true, _lookName] remoteExecCall ["ALife_fnc_resourceProgress", _owner];
[format ["%1 at the %2. Press Windows again to stop.", _verb, getText (_cfg >> "name")], "info"] call _fnc_reply;

// The helpers above read _record, _faction, _carry, _tool and _fnc_items:
// a spawned script only sees what it's given, so they go along too.
[_unit, _uid, _owner, _cfg, _weights, _rare, _keepAll, _time, _double, _fnc_room, _fnc_inZone, _fnc_hasTool, _fnc_reply, _faction, _record, _carry, _tool, _fnc_items, _prop, _anim, _verb] spawn {
    params ["_unit", "_uid", "_owner", "_cfg", "_weights", "_rare", "_keepAll", "_time", "_double", "_fnc_room", "_fnc_inZone", "_fnc_hasTool", "_fnc_reply", "_faction", "_record", "_carry", "_tool", "_fnc_items", "_prop", "_anim", "_verb"];
    private _skill = getText (_cfg >> "skill");
    getArray (_cfg >> "xp") params [["_xpCommon", 1], ["_xpRare", 1]];
    private _found = createHashMap; // item -> how many kept this run
    private _why = "";
    private _label = format ["%1 at the %2", _verb, getText (_cfg >> "name")];

    while { _why == "" } do {
        ["start", _label, _time, _anim] remoteExecCall ["ALife_fnc_resourceProgress", _owner];
        // Wait out the swing in small steps, so "stop" or walking off ends it now.
        private _end = time + _time;
        while { time < _end && { _why == "" } } do {
            sleep 0.25;
            _why = switch (true) do {
                case (!(ALife_mining getOrDefault [_uid, false])): { "stopped" };
                case (isNull _unit || { !alive _unit }): { "dead" };
                case (_unit getVariable ["alife_restrained", false]): { "restrained" };
                case (!(call _fnc_inZone)): { "moved" };
                default { "" };
            };
        };
        if (_why != "") then { break; };
        if !(call _fnc_hasTool) then { _why = "tool"; break; };

        private _item = selectRandomWeighted _weights;
        private _isRare = _item == _rare;
        private _amount = [1, 2] select (random 1 < _double);

        // Skill XP for every swing, more for the rare find.
        if (_skill != "") then { ["xp", _unit, _skill, [_xpCommon, _xpRare] select _isRare] call ALife_fnc_skills; };

        if (!_keepAll && { !_isRare }) then { continue; }; // left on the ground
        _amount = _amount min ([_item] call _fnc_room);
        if (_amount < 1) then { _why = "full"; break; };
        if !([_uid, _faction, _item, _amount] call ALife_fnc_itemsChange) then { _why = "save"; break; };
        _found set [_item, (_found getOrDefault [_item, 0]) + _amount];
        private _name = getText (missionConfigFile >> "CfgItems" >> _item >> "displayName");
        if (_isRare && { _rare != "" }) then {
            [format ["+%1 %2!", _amount, _name], "success"] call _fnc_reply;
        };
        _label = format ["%1 at the %2 (%3)", _verb, getText (_cfg >> "name"),
            ((keys _found) apply { format ["%1 %2", _found get _x, getText (missionConfigFile >> "CfgItems" >> _x >> "displayName")] }) joinString ", "];
        [_unit] call ALife_fnc_requestPhoneData;
    };

    ALife_busy deleteAt _uid;
    ALife_mining deleteAt _uid;
    if (!isNull _prop) then { deleteVehicle _prop; };
    ["mining", false] remoteExecCall ["ALife_fnc_resourceProgress", _owner];
    private _total = ((keys _found) apply { format ["%1 %2", _found get _x, getText (missionConfigFile >> "CfgItems" >> _x >> "displayName")] }) joinString ", ";
    private _summary = [", nothing kept.", format [": %1.", _total]] select (_total != "");
    private _message = switch (_why) do {
        case "stopped": { format ["You stopped %1", toLower _verb] };
        case "moved": { "You left" };
        case "full": { "Your pockets are full" };
        case "tool": { "You don't have your tool any more" };
        case "save": { format ["%1 stopped: that didn't save", _verb] };
        default { format ["%1 stopped", _verb] };
    };
    if (_why != "dead") then { [_message + _summary, ["info", "warning"] select (_why in ["full", "tool", "save"])] call _fnc_reply; };
};
