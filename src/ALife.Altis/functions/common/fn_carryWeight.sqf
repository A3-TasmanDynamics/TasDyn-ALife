/*
    ALife_fnc_carryWeight (common)

    How much a player can carry (item weights): CfgALife >> carryWeight,
    plus the Strong Back perk, plus the backpack they're wearing
    (CfgClothing.hpp >> BackpackCarry; a backpack not listed adds nothing).
    Taking a backpack off doesn't drop anything -- you just can't pick up
    more until you're under the limit again.

    Arguments:
        0: HASHMAP or ARRAY - their perks (see ALife_fnc_perkRank)
        1: OBJECT - their unit (objNull: no backpack counted)

    Returns:
        NUMBER
*/

params [["_perks", createHashMap, [createHashMap, []]], ["_unit", objNull, [objNull]]];

getNumber (missionConfigFile >> "CfgALife" >> "carryWeight")
    + ([_perks, "strongBack"] call ALife_fnc_perkRank) * getNumber (missionConfigFile >> "CfgPerks" >> "strongBack" >> "perRank")
    + ([0, getNumber (missionConfigFile >> "BackpackCarry" >> backpack _unit)] select !isNull _unit)
