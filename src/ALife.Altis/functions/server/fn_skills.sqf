/*
    ALife_fnc_skills (server; "learn" is called by the client -- the phone's
    Perks app -- through ALife_fnc_skillsLearn)

    Skills and the talent tree (config\CfgSkills.hpp). XP and perk ranks
    live in the database (player_skills, player_perks, the extension's
    "skills" command) and, while you're on, in your session record as
    "skills" (skill -> XP) and "perks" (perk -> rank).

        ["load", uid, record]          - read them into the record (on load)
        ["xp", unit, skill, amount]    - add XP; tells them on a level up.
                                         Returns the new total (or -1)
        ["learn", unit, perk]          - spend a point on a perk: checked
                                         here (rank, requirement, points)
        ["fitnessLoop"]                - (once, at server start) Fitness XP:
                                         every 30 s, each spawned player on
                                         foot gets 1 XP per 50 m moved since
                                         the last check. Over 300 m (a
                                         teleport) or in a vehicle: nothing.
*/

params [["_mode", "", [""]]];

if (!isServer) exitWith {};
// Not callable over the network: clients reach "learn" through
// ALife_fnc_skillsLearn, so "load" and "xp" stay server-only. (Not an
// isRemoteExecuted check: that's also true when the server calls this from
// inside a client's request, e.g. XP from mining.)

switch (_mode) do {
    case "load": {
        params ["", ["_uid", "", [""]], ["_record", createHashMap, [createHashMap]]];
        private _skills = createHashMap;
        private _perks = createHashMap;
        private _r = ["skills", ["get", _uid]] call ALife_fnc_extension;
        if ((_r select [0, 3]) == "OK:") then {
            private _data = parseSimpleArray (_r select [3]);
            _data params [["_s", []], ["_p", []]];
            { if (_x isEqualTypeParams ["", 0]) then { _skills set [_x select 0, _x select 1]; }; } forEach _s;
            { if (_x isEqualTypeParams ["", 0]) then { _perks set [_x select 0, _x select 1]; }; } forEach _p;
        } else {
            diag_log format ["[ALife] skills for %1 failed to load: %2", _uid, _r];
        };
        _record set ["skills", _skills];
        _record set ["perks", _perks];
    };

    case "xp": {
        params ["", ["_unit", objNull, [objNull]], ["_skill", "", [""]], ["_amount", 0, [0]]];
        if (isNull _unit || { _amount < 1 } || { !isClass (missionConfigFile >> "CfgSkills" >> _skill) }) exitWith { -1 };
        private _uid = getPlayerUID _unit;
        private _record = ALife_sessions getOrDefault [_uid, createHashMap];
        private _skills = _record getOrDefault ["skills", createHashMap, true];
        private _before = _skills getOrDefault [_skill, 0];

        private _r = ["skills", ["xp", _uid, _skill, str (round _amount)]] call ALife_fnc_extension;
        if ((_r select [0, 3]) != "OK:") exitWith {
            diag_log format ["[ALife] XP for %1 (%2 +%3) failed: %4", _uid, _skill, _amount, _r];
            -1
        };
        private _after = parseNumber (_r select [3]);
        _skills set [_skill, _after];

        private _old = ([_skill, _before] call ALife_fnc_skillLevel) select 0;
        private _new = ([_skill, _after] call ALife_fnc_skillLevel) select 0;
        if (_new > _old) then {
            [format ["%1 level %2! You have a talent point to spend: phone > Perks.",
                getText (missionConfigFile >> "CfgSkills" >> _skill >> "name"), _new], "success"] remoteExecCall ["ALife_fnc_notify", owner _unit];
            [_unit] call ALife_fnc_requestPhoneData;
        };
        _after
    };

    case "fitnessLoop": {
        if (!isNil "ALife_fitnessRunning") exitWith {};
        ALife_fitnessRunning = true;
        [] spawn {
            private _last = createHashMap; // uid -> where they were last check
            while { true } do {
                sleep 30;
                private _seen = [];
                {
                    private _unit = _x;
                    private _uid = getPlayerUID _unit;
                    private _record = ALife_sessions getOrDefault [_uid, createHashMap];
                    if (_uid != "" && { alive _unit } && { (_record getOrDefault ["status", ""]) == "OK" }) then {
                        _seen pushBack _uid;
                        private _pos = getPosATL _unit;
                        private _before = _last getOrDefault [_uid, []];
                        _last set [_uid, _pos];
                        if (_before isNotEqualTo [] && { vehicle _unit == _unit } && { !(_unit getVariable ["alife_restrained", false]) }) then {
                            private _moved = _before distance2D _pos;
                            if (_moved >= 50 && { _moved <= 300 }) then {
                                ["xp", _unit, "fitness", floor (_moved / 50)] call ALife_fnc_skills;
                            };
                        };
                    };
                } forEach allPlayers;
                // Forget people who've left.
                { if !(_x in _seen) then { _last deleteAt _x; }; } forEach (keys _last);
            };
        };
    };

    case "learn": {
        params ["", ["_unit", objNull, [objNull]], ["_perk", "", [""]]];
        if (isNull _unit) exitWith {};
        if (isRemoteExecuted && { remoteExecutedOwner != owner _unit }) exitWith {};
        private _owner = owner _unit;
        private _fnc_reply = { (if (_this isEqualType []) then { _this } else { [_this, "warning"] }) remoteExecCall ["ALife_fnc_notify", _owner]; };
        private _uid = getPlayerUID _unit;
        private _record = ALife_sessions getOrDefault [_uid, createHashMap];
        if ((_record getOrDefault ["status", ""]) != "OK") exitWith {};

        private _cfg = missionConfigFile >> "CfgPerks" >> _perk;
        if (!isClass _cfg) exitWith { "That perk doesn't exist." call _fnc_reply; };
        private _skill = getText (_cfg >> "skill");
        private _perks = _record getOrDefault ["perks", createHashMap, true];
        private _skills = _record getOrDefault ["skills", createHashMap, true];
        private _rank = _perks getOrDefault [_perk, 0];

        if (_rank >= getNumber (_cfg >> "maxRank")) exitWith { "You already have every rank of that perk." call _fnc_reply; };
        getArray (_cfg >> "requires") params [["_needPerk", ""], ["_needRank", 0]];
        if (_needPerk != "" && { (_perks getOrDefault [_needPerk, 0]) < _needRank }) exitWith {
            format ["You need %1 rank %2 first.", getText (missionConfigFile >> "CfgPerks" >> _needPerk >> "name"), _needRank] call _fnc_reply;
        };
        if (([_skill, _skills getOrDefault [_skill, 0], _perks] call ALife_fnc_perkPoints) < 1) exitWith {
            format ["No %1 points to spend. Level up %1 to earn more.", getText (missionConfigFile >> "CfgSkills" >> _skill >> "name")] call _fnc_reply;
        };

        private _r = ["skills", ["perk", _uid, _perk, str (_rank + 1)]] call ALife_fnc_extension;
        if (_r != "OK") exitWith {
            diag_log format ["[ALife] perk %1 for %2 failed: %3", _perk, _uid, _r];
            "That didn't save. Try again." call _fnc_reply;
        };
        _perks set [_perk, _rank + 1];
        [format ["%1 rank %2 learned.", getText (_cfg >> "name"), _rank + 1], "success"] call _fnc_reply;
        [_unit] call ALife_fnc_requestPhoneData;
    };
};
