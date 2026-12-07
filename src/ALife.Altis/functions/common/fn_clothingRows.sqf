/*
    ALife_fnc_clothingRows (common)

    A clothing shop's rows for one list (uniforms, headgear, goggles, vests,
    backpacks): its own rows, then the rows of each shared list it names in
    lists[] (ClothingLists, CfgClothing.hpp) that fill that list. A class in
    both keeps the shop's own row (its price, licence, level); a class in two
    shared lists keeps the first.

    Arguments:
        0: CONFIG - a ClothingShops shop
        1: STRING - "uniforms", "headgear", "goggles", "vests" or "backpacks"

    Returns:
        ARRAY - rows: [class, name, price, licence, level]
*/

params [["_shop", configNull, [configNull]], ["_list", "", [""]]];

private _rows = +(getArray (_shop >> _list));
private _have = _rows apply { toLowerANSI (_x select 0) };
{
    private _shared = missionConfigFile >> "ClothingLists" >> _x;
    if (getText (_shared >> "list") == _list) then {
        {
            private _c = toLowerANSI (_x select 0);
            if !(_c in _have) then { _have pushBack _c; _rows pushBack _x; };
        } forEach getArray (_shared >> "rows");
    };
} forEach getArray (_shop >> "lists");
_rows
