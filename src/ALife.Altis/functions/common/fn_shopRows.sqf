/*
    ALife_fnc_shopRows (common)

    A shop's rows for one of its lists: its own rows, then the rows of each
    shared list it names in lists[] that has that list too. Shared lists sit
    beside the shops: ClothingShops -> ClothingLists, WeaponShops ->
    WeaponLists. A shared list is laid out like a shop (headgear[], items[],
    mags[]...). A class in both keeps the shop's own row (its price, licence,
    level); a class in two shared lists keeps the first.

    Arguments:
        0: CONFIG - a ClothingShops or WeaponShops shop
        1: STRING - the list: "uniforms", "headgear", "goggles", "vests",
           "backpacks" (clothing); "items", "mags", "accs" (weapons)

    Returns:
        ARRAY - rows, as the shop's own (class first)
*/

params [["_shop", configNull, [configNull]], ["_list", "", [""]]];

private _rows = +(getArray (_shop >> _list));
private _hier = configHierarchy _shop;
if (count _hier < 3) exitWith { _rows };
private _root = configName (_hier select 1);                        // "ClothingShops"
private _lists = missionConfigFile >> ((_root select [0, count _root - 5]) + "Lists"); // "ClothingLists"
private _have = _rows apply { toLowerANSI (_x select 0) };
{
    {
        private _c = toLowerANSI (_x param [0, ""]);
        if !(_c in _have) then { _have pushBack _c; _rows pushBack _x; };
    } forEach getArray (_lists >> _x >> _list);
} forEach getArray (_shop >> "lists");
_rows
