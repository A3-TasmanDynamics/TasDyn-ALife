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
        ["mining", true / false, look]  - mining / picking began / ended (ALife_mining;
                                          look: CfgGatheringLooks class;
                                          Windows then stops it). Ending it
                                          clears the bar straight away.

    While working, with that look's moves[] set (CfgGatheringLooks), you play those moves
    in turn (synced to everyone: ALife_fnc_animSync) instead of kneeling;
    your weapon is put away first (Left Shift + H gets it back).
*/

params [["_mode", "", [""]]];

if (!hasInterface) exitWith {};

if (_mode == "mining") exitWith {
    ALife_mining = _this param [1, false, [false]];
    ALife_miningLook = _this param [2, "", [""]];
    if (!ALife_mining) then { ALife_progressJob = nil; };
    // Hands free: put the weapon away (as Left Shift + H does).
    if (ALife_mining && { currentWeapon player != "" } && { vehicle player == player }) then {
        ALife_holstered = currentWeapon player;
        player action ["SwitchWeapon", player, player, 100];
    };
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
    // The look's moves (CfgGatheringLooks): one after another, every moveTime s.
    private _lookCfg = missionConfigFile >> "CfgGatheringLooks" >> (missionNamespace getVariable ["ALife_miningLook", ""]);
    private _moves = (getArray (_lookCfg >> "moves")) select { _x isEqualType "" };
    private _swingEvery = getNumber (_lookCfg >> "moveTime") max 0.5;
    private _nextSwing = 0;
    private _swings = 0;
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
        // Mining: swing. Otherwise keep working (re-started only after 2 s out of the move).
        if ((missionNamespace getVariable ["ALife_mining", false]) && { _moves isNotEqualTo [] } && { vehicle player == player }) then {
            if (diag_tickTime >= _nextSwing) then {
                private _move = _moves select (_swings mod count _moves);
                _swings = _swings + 1;
                player switchMove _move;
                [player, _move] remoteExecCall ["ALife_fnc_animSync", 2];
                _nextSwing = diag_tickTime + _swingEvery;
            };
        } else {
            if (_anim != "" && { vehicle player == player }) then {
                if ((animationState player) find "ainvpknlmstpsnonwnondnon_medic" == 0) then { _outSince = -1; } else {
                    if (_outSince < 0) then { _outSince = diag_tickTime; };
                    if (diag_tickTime - _outSince > 2) then { player playMoveNow _anim; _outSince = diag_tickTime; };
                };
            };
        };
        sleep 0.1;
    };
    "ALife_progress" cutText ["", "PLAIN"];
    if (alive player && { vehicle player == player }) then {
        if (_swings > 0) then {
            // Out of the swing, standing (and the same for everyone else).
            player switchMove "AmovPercMstpSnonWnonDnon";
            [player, "AmovPercMstpSnonWnonDnon"] remoteExecCall ["ALife_fnc_animSync", 2];
        } else {
            if (_anim != "") then { player playMoveNow "AinvPknlMstpSnonWnonDnon_medicEnd"; };
        };
    };
    ALife_progressJob = nil;
    ALife_using = nil;
};
