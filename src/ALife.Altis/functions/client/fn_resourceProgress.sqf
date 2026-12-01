/*
    ALife_fnc_resourceProgress (client, called by the server)

    The progress bar (ui\progress.hpp) and a kneeling work move while the
    server mines or processes for you (ALife_fnc_requestGather,
    ALife_fnc_requestProcess). The server keeps the time and decides the
    result; moving out of the area stops it there.

        ["start", label, seconds, move] - (re)start the bar. While mining,
                                          each swing sends a new "start":
                                          the bar restarts in place and you
                                          stay kneeling between swings.
        ["mining", true / false]        - mining began / ended (ALife_mining;
                                          Windows then stops it). Ending it
                                          clears the bar straight away.
*/

params [["_mode", "", [""]]];

if (!hasInterface) exitWith {};

if (_mode == "mining") exitWith {
    ALife_mining = _this param [1, false, [false]];
    if (!ALife_mining) then { ALife_progressJob = nil; };
};
if (_mode != "start") exitWith {};

params ["", ["_label", "", [""]], ["_duration", 1, [0]], ["_anim", "", [""]]];
ALife_progressJob = [_label, diag_tickTime, _duration max 0.5, _anim];
if (!isNil "ALife_using") exitWith {}; // the running bar picks the new job up
if (dialog) then { closeDialog 0; };

[] spawn {
    ALife_using = true;
    private _outSince = -1;
    private _anim = ALife_progressJob select 3;
    "ALife_progress" cutRsc ["ALife_Progress", "PLAIN", 0, false];
    if (_anim != "" && { vehicle player == player }) then { player playMoveNow _anim; };
    while { !isNil "ALife_progressJob" && { alive player } } do {
        ALife_progressJob params ["_label", "_began", "_duration"];
        private _done = (diag_tickTime - _began) / _duration;
        // Past the end: finished -- unless mining, where the next swing's
        // "start" is on its way (a short grace, then give up).
        if (_done >= 1 && { !(missionNamespace getVariable ["ALife_mining", false]) || { diag_tickTime - _began > _duration + 1.5 } }) then {
            ALife_progressJob = nil;
            continue;
        };
        private _display = uiNamespace getVariable ["ALife_Progress", displayNull];
        if (!isNull _display) then {
            (_display displayCtrl 9201) ctrlSetText _label;
            (_display displayCtrl 9202) progressSetPosition (_done min 1);
        };
        // Keep working (re-started only after 2 s out of the move).
        if (_anim != "" && { vehicle player == player }) then {
            if ((animationState player) find "ainvpknlmstpsnonwnondnon_medic" == 0) then { _outSince = -1; } else {
                if (_outSince < 0) then { _outSince = diag_tickTime; };
                if (diag_tickTime - _outSince > 2) then { player playMoveNow _anim; _outSince = diag_tickTime; };
            };
        };
        sleep 0.1;
    };
    "ALife_progress" cutText ["", "PLAIN"];
    if (_anim != "" && { alive player } && { vehicle player == player }) then { player playMoveNow "AinvPknlMstpSnonWnonDnon_medicEnd"; };
    ALife_progressJob = nil;
    ALife_using = nil;
};
