/*
    ALife_fnc_carryWeight (common)

    How much a player can carry (item weights): CfgALife >> carryWeight plus
    the Strong Back perk.

    Arguments:
        0: HASHMAP or ARRAY - their perks (see ALife_fnc_perkRank)

    Returns:
        NUMBER
*/

params [["_perks", createHashMap, [createHashMap, []]]];

getNumber (missionConfigFile >> "CfgALife" >> "carryWeight")
    + ([_perks, "strongBack"] call ALife_fnc_perkRank) * getNumber (missionConfigFile >> "CfgPerks" >> "strongBack" >> "perRank")
