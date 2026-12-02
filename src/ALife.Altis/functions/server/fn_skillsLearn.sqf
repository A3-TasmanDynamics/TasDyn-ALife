/*
    ALife_fnc_skillsLearn (server, called by the client: the phone's Perks app)

    The only way a client reaches ALife_fnc_skills: spend a point on a perk
    (checked there). The other modes (load, xp) stay server-only.

    Arguments:
        0: OBJECT - the player
        1: STRING - perk (CfgPerks)
*/

params [["_unit", objNull, [objNull]], ["_perk", "", [""]]];

if (!isServer) exitWith {};
["learn", _unit, _perk] call ALife_fnc_skills;
