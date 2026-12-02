/*
    ALife_fnc_houseAt (common)

    The house (CfgHouses >> Buildings) a unit is at: the building they're
    looking at (on a player's own machine), else the one they're standing
    in (its roof or upper floor is above them).

    Arguments:
        0: OBJECT - the unit

    Returns:
        OBJECT - the building, or objNull
*/

params [["_unit", objNull, [objNull]]];

if (isNull _unit) exitWith { objNull };
private _cfg = missionConfigFile >> "CfgHouses";
private _range = getNumber (_cfg >> "range");
private _isHouse = { !isNull _this && { isClass (_cfg >> "Buildings" >> typeOf _this) } && { _unit distance _this <= _range } };

private _looked = if (hasInterface && { _unit == player }) then { cursorObject } else { objNull };
if (_looked call _isHouse) exitWith { _looked };

// Inside: what's above your head.
private _eye = eyePos _unit;
private _hits = lineIntersectsSurfaces [_eye, _eye vectorAdd [0, 0, 20], _unit, objNull, true, 1, "GEOM", "NONE"];
if (_hits isEqualTo []) exitWith { objNull };
(_hits select 0) params ["", "", ["_hit", objNull], ["_parent", objNull]];
private _building = [_hit, _parent] select (!isNull _parent);
if (_building call _isHouse) exitWith { _building };
objNull
