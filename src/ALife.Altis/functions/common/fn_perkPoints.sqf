/*
    ALife_fnc_perkPoints (common)

    Talent points left to spend in one skill's branch: one per level past 1,
    minus the ranks already taken in that branch's perks (CfgPerks with this
    skill).

    Arguments:
        0: STRING - CfgSkills class
        1: NUMBER - the skill's total XP
        2: HASHMAP or ARRAY - their perks (see ALife_fnc_perkRank)

    Returns:
        NUMBER - points left (never below 0)
*/

params [["_skill", "", [""]], ["_xp", 0, [0]], ["_perks", createHashMap, [createHashMap, []]]];

private _level = ([_skill, _xp] call ALife_fnc_skillLevel) select 0;
private _spent = 0;
{
    if (getText (_x >> "skill") == _skill) then { _spent = _spent + ([_perks, configName _x] call ALife_fnc_perkRank); };
} forEach ("true" configClasses (missionConfigFile >> "CfgPerks"));

((_level - 1) - _spent) max 0
