/*
    ALife_fnc_requestRevive (server, called by the reviver's client)

    Someone finished reviving a downed player: a medic with a Defibrillator
    (Revive), or anyone at all doing CPR -- no Defibrillator, and it only
    works sometimes (CfgALife >> cprChance %, plus the CPR Training perk).
    Checks the reviver (alive, close by; a medic with a Defibrillator for
    Revive) and the body (still downed, its player still connected), rolls
    for CPR, and tells the
    downed player's machine to get up (ALife_fnc_revived). The player's
    machine then respawns them and ALife_fnc_completeRevive puts them back
    where they fell, with their gear.

    Medical XP: 40 for a Revive; CPR 5 a try, 30 if it works.

    Arguments:
        0: OBJECT - the medic (or whoever did CPR)
        1: OBJECT - the downed body
        2: BOOL   - CPR (true) or a Defibrillator revive (false, default)
*/

params [["_medic", objNull, [objNull]], ["_body", objNull, [objNull]], ["_cpr", false, [false]]];

if (!isServer || { isNull _medic } || { isNull _body }) exitWith {};
if (isRemoteExecuted && { remoteExecutedOwner != owner _medic }) exitWith {};

private _owner = owner _medic;
private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
private _medicUid = getPlayerUID _medic;

if (!alive _medic || { (_medic getVariable ["alife_faction", ""]) == "" }) exitWith {};
if (!_cpr && { (_medic getVariable ["alife_faction", ""]) != "medic" }) exitWith {};
if (alive _body || { !(_body getVariable ["alife_downed", false]) }) exitWith { "They can't be revived." call _fnc_reply; };
if (_medic distance _body > 5) exitWith { "Get closer to them." call _fnc_reply; };

// Until they respawn, the body still belongs to the player's machine; if
// they've left, it belongs to the server.
private _uid = _body getVariable ["alife_uid", ""];
private _patientClient = owner _body;
if (_uid == "" || { _patientClient <= 2 }) exitWith { "They've left the server." call _fnc_reply; };

// A Defibrillator: needed for Revive, not used up.
private _items = (ALife_sessions getOrDefault [_medicUid, createHashMap]) getOrDefault ["medic_items", []];
if (!_cpr && { (_items findIf { _x isEqualTypeParams ["", 0] && { (_x select 0) == "defib" } && { (_x select 1) > 0 } }) < 0 }) exitWith {
    "You need a Defibrillator. Buy one at the hospital (Medical Supplies)." call _fnc_reply;
};

// CPR: a chance, not a sure thing. A miss leaves them down -- try again.
private _missed = false;
if (_cpr) then {
    private _perks = (ALife_sessions getOrDefault [_medicUid, createHashMap]) getOrDefault ["perks", createHashMap];
    private _chance = getNumber (missionConfigFile >> "CfgALife" >> "cprChance") + ([_perks, "cprTraining"] call ALife_fnc_perkValue);
    ["xp", _medic, "medical", 5] call ALife_fnc_skills;
    _missed = random 100 >= _chance;
};
if (_missed) exitWith {
    format ["CPR didn't bring %1 back. Keep trying, or get a medic.", _body getVariable ["alife_name", "them"]] call _fnc_reply;
};

// Claim the body so a second medic can't revive it at the same time.
_body setVariable ["alife_downed", false, true];

if (isNil "ALife_revives") then { ALife_revives = createHashMap; };
ALife_revives set [_uid, [getPosATL _body, getUnitLoadout _body, _body, name _medic]];

diag_log format ["[ALife] %1 (%2) revived %3 with %4", name _medic, _medicUid, _uid, ["a defibrillator", "CPR"] select _cpr];
["xp", _medic, "medical", [40, 25] select _cpr] call ALife_fnc_skills; // CPR: + the 5 for trying = 30
[name _medic] remoteExecCall ["ALife_fnc_revived", _patientClient];
[format ["You %1 %2.", ["revived", "brought back"] select _cpr, _body getVariable ["alife_name", "them"]], "success"] call _fnc_reply;
[_medic] call ALife_fnc_requestPhoneData;
