/*
    ALife_fnc_skillLevel (common)

    A skill's level from its XP (CfgSkills: total XP for level L is
    xpPerLevel * (L - 1)^2, up to maxLevel).

    Arguments:
        0: STRING - CfgSkills class
        1: NUMBER - total XP

    Returns:
        ARRAY - [level, XP where this level began, XP for the next level
                 (-1 at the top level)]
*/

params [["_skill", "", [""]], ["_xp", 0, [0]]];

private _cfg = missionConfigFile >> "CfgSkills" >> _skill;
private _per = getNumber (_cfg >> "xpPerLevel") max 1;
private _max = getNumber (_cfg >> "maxLevel") max 1;

private _level = ((floor sqrt ((_xp max 0) / _per)) + 1) min _max;
private _start = _per * (_level - 1) ^ 2;
private _next = [_per * _level ^ 2, -1] select (_level >= _max);

[_level, _start, _next]
