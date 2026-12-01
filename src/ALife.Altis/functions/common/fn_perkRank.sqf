/*
    ALife_fnc_perkRank (common)

    A player's rank in one perk (0 if they don't have it).

    Arguments:
        0: HASHMAP or ARRAY - their perks: perk -> rank (the server's
           record), or [[perk, rank], ...] (the phone's data)
        1: STRING - CfgPerks class

    Returns:
        NUMBER
*/

params [["_perks", createHashMap, [createHashMap, []]], ["_perk", "", [""]]];

if (_perks isEqualType createHashMap) exitWith { _perks getOrDefault [_perk, 0] };
private _i = _perks findIf { _x isEqualTypeParams ["", 0] && { (_x select 0) == _perk } };
if (_i < 0) exitWith { 0 };
(_perks select _i) select 1
