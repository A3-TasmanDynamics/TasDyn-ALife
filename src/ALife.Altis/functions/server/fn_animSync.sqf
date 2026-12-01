/*
    ALife_fnc_animSync (server, called by the client)

    switchMove only changes an animation on the machine that runs it, so a
    player's own switch (the move out of the surrender pose, a mining swing) is passed
    on to everyone else here (ALife_fnc_animApply). Only listed moves, and
    only for the caller's own unit.

    Arguments:
        0: OBJECT - the player's unit
        1: STRING - the move
*/

params [["_unit", objNull, [objNull]], ["_move", "", [""]]];

if (!isServer || { isNull _unit } || { !alive _unit }) exitWith {};
if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith {};
// The surrender exit, standing, and the mining / picking moves (CfgGatheringLooks).
private _allowed = ["AmovPercMstpSsurWnonDnon_AmovPercMstpSnonWnonDnon", "AmovPercMstpSnonWnonDnon"];
{ _allowed append getArray (_x >> "moves"); } forEach ("true" configClasses (missionConfigFile >> "CfgGatheringLooks"));
if !(_move in _allowed) exitWith {};

[_unit, _move] remoteExecCall ["ALife_fnc_animApply", -2];
