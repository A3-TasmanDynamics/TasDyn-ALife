/*
    ALife_fnc_gearCrate (server)

    Gear kept in a crate (police / EMS lockers, house gear storage): what's
    in one, as saved in the database, and putting it back.

    Gear: [["items", [[class, n], ...]], ["mags", [[class, ammo], ...]],
           ["weapons", weaponsItemsCargo], ["containers", [[class, items, mags, weapons], ...]]]
    (uniforms, vests and backpacks are "containers", with what's in them).

    Modes:
        ["read", crate]          - ARRAY: its gear
        ["fill", crate, gear]    - put that gear in it
        ["empty", gear]          - BOOL: nothing in it
*/

params [["_mode", "", [""]], ["_box", objNull], ["_gear", []]];

private _fnc_pairs = {
    (getItemCargo _this) params [["_classes", []], ["_counts", []]];
    private _out = [];
    { _out pushBack [_x, _counts select _forEachIndex]; } forEach _classes;
    _out
};

switch (_mode) do {
    case "read": {
        private _containers = everyContainer _box;
        // Uniforms and vests are items as well as containers: listed once, with their contents.
        private _items = _box call _fnc_pairs;
        {
            private _class = _x select 0;
            private _i = _items findIf { (_x select 0) == _class };
            if (_i >= 0) then {
                private _n = ((_items select _i) select 1) - 1;
                if (_n > 0) then { (_items select _i) set [1, _n]; } else { _items deleteAt _i; };
            };
        } forEach _containers;
        [
            ["items", _items],
            ["mags", magazinesAmmoCargo _box],
            ["weapons", weaponsItemsCargo _box],
            ["containers", _containers apply { [_x select 0, (_x select 1) call _fnc_pairs, magazinesAmmoCargo (_x select 1), weaponsItemsCargo (_x select 1)] }]
        ]
    };
    case "fill": {
        private _fnc_into = {
            params ["_c", ["_items", []], ["_mags", []], ["_weapons", []]];
            { _c addItemCargoGlobal [_x select 0, _x select 1]; } forEach (_items select { _x isEqualTypeParams ["", 0] });
            { _c addMagazineAmmoCargo [_x select 0, 1, _x select 1]; } forEach (_mags select { _x isEqualTypeParams ["", 0] });
            { _c addWeaponWithAttachmentsCargoGlobal [_x, 1]; } forEach (_weapons select { _x isEqualType [] && { (_x param [0, ""]) isEqualType "" } });
        };
        private _data = createHashMapFromArray (_gear select { _x isEqualTypeParams ["", []] });
        [_box, _data getOrDefault ["items", []], _data getOrDefault ["mags", []], _data getOrDefault ["weapons", []]] call _fnc_into;
        {
            _x params [["_class", ""], ["_items", []], ["_mags", []], ["_weapons", []]];
            if (_class isEqualType "" && { _class != "" }) then {
                private _before = (everyContainer _box) apply { _x select 1 };
                if (isClass (configFile >> "CfgVehicles" >> _class)) then { _box addBackpackCargoGlobal [_class, 1]; } else { _box addItemCargoGlobal [_class, 1]; };
                private _new = ((everyContainer _box) apply { _x select 1 }) - _before;
                if (_new isNotEqualTo []) then { [_new select 0, _items, _mags, _weapons] call _fnc_into; };
            };
        } forEach (_data getOrDefault ["containers", []]);
    };
    case "empty": {
        private _g = _box; // ["empty", gear]
        !(_g isEqualType []) || { (_g findIf { _x isEqualTypeParams ["", []] && { (_x select 1) isNotEqualTo [] } }) < 0 }
    };
};
