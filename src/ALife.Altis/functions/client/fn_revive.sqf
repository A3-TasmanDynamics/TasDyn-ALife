/*
    ALife_fnc_revive (medic's client, scheduled)

    The Revive action: kneel over the body for CfgALife >> reviveTime
    seconds with a progress bar (ui\progress.hpp). Moving away, dying, or
    the body being revived/respawned by then cancels it. When it finishes,
    the server checks everything again (the medic needs a Defibrillator,
    which isn't used up)
    (ALife_fnc_requestRevive).

    CPR is the same action for anyone, no Defibrillator: CfgALife >> cprTime
    seconds, and the server rolls whether it works (cprChance %, plus the
    CPR Training perk). The Steady Hands perk makes both faster.

    Arguments:
        ["start", body]   - a medic's Revive (Defibrillator)
        ["cpr", body]     - CPR (anyone)
*/

params ["_mode", ["_body", objNull]];

if (!(_mode in ["start", "cpr"]) || { isNull _body } || { !isNil "ALife_reviving" }) exitWith {};
private _cpr = _mode == "cpr";

private _defibs = 0;
{
    if ((_x select 0) == "defib") then { _defibs = _x select 1; };
} forEach ((missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["items", []]);
if (!_cpr && { _defibs < 1 }) exitWith {
    ["You need a Defibrillator. Buy one at the hospital (Medical Supplies).", "warning"] call ALife_fnc_toast;
};

ALife_reviving = true;
private _name = _body getVariable ["alife_name", "them"];
private _steady = ([(missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["perks", []], "steadyHands"] call ALife_fnc_perkValue) / 100;
private _duration = ((getNumber (missionConfigFile >> "CfgALife" >> (["reviveTime", "cprTime"] select _cpr))) * (1 - _steady)) max 1;
private _start = getPosATL player;
private _began = diag_tickTime;
private _done = false;

"ALife_progress" cutRsc ["ALife_Progress", "PLAIN", 0, false];
player playMoveNow "AinvPknlMstpSnonWnonDnon_medic_1";

while { true } do {
    private _elapsed = diag_tickTime - _began;
    private _display = uiNamespace getVariable ["ALife_Progress", displayNull];
    if (!isNull _display) then {
        (_display displayCtrl 9201) ctrlSetText format [["Reviving %1...", "CPR on %1..."] select _cpr, _name];
        (_display displayCtrl 9202) progressSetPosition (_elapsed / _duration);
    };

    if (_elapsed >= _duration) exitWith { _done = true; };
    if (!alive player || { player distance _start > 1.5 } || { player distance _body > 4 }
        || { !(_body getVariable ["alife_downed", false]) }) exitWith {};

    // Keep the medic animation going for the whole revive.
    if (animationState player != "ainvpknlmstpsnonwnondnon_medic_1") then {
        player playMoveNow "AinvPknlMstpSnonWnonDnon_medic_1";
    };
    sleep 0.1;
};

"ALife_progress" cutText ["", "PLAIN"];
if (alive player) then { player switchMove ""; };
ALife_reviving = nil;

if (_done) then {
    [player, _body, _cpr] remoteExec ["ALife_fnc_requestRevive", 2];
} else {
    [["Revive cancelled.", "CPR stopped."] select _cpr, "warning"] call ALife_fnc_toast;
};
