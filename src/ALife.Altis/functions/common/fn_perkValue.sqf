/*
    ALife_fnc_perkValue (common)

    A perk's total effect for a player: their rank in it times its perRank
    (CfgPerks), e.g. Quick Fix rank 2 at 15 per rank -> 30 (meaning 30%).

    Arguments:
        0: HASHMAP or ARRAY - their perks (see ALife_fnc_perkRank)
        1: STRING - CfgPerks class

    Returns:
        NUMBER - 0 if they don't have it
*/

params [["_perks", createHashMap, [createHashMap, []]], ["_perk", "", [""]]];

([_perks, _perk] call ALife_fnc_perkRank) * getNumber (missionConfigFile >> "CfgPerks" >> _perk >> "perRank")
