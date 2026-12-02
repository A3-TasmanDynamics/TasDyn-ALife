/*
    ALife_fnc_houseMenu (client; "progress", "alarm" are called by the server)

    Houses (config\CfgHouses.hpp, ALife_fnc_house on the server -- reached through ALife_fnc_houseRequest -- which
    checks everything again).

    Modes:
        ["open", house]                      - the house's radial menu (Windows on it / inside it).
                                               Returns BOOL: false if there's nothing to do here
        ["progress", [house, seconds, text]] - the raid / break-in bar; done -> the server's "finish"
        ["alarm", [id, on, position, text]]  - police and the owner: a break-in's map marker
        ["markers"]                          - your houses (and ones you have a key to) on the map
*/

params ["_mode", ["_arg", objNull]];

private _cfg = missionConfigFile >> "CfgHouses";
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };
private _fnc_key = {
    private _p = getPosWorld _this;
    format ["%1@%2_%3", typeOf _this, round (_p select 0), round (_p select 1)]
};

switch (_mode) do {
    case "open": {
        private _house = _arg;
        if (isNull _house) exitWith { false };
        private _size = _cfg >> "Sizes" >> getText (_cfg >> "Buildings" >> typeOf _house >> "size");
        private _town = nearestLocations [getPosWorld _house, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], 3000];
        private _name = if (_town isEqualTo []) then { getText (_size >> "name") } else { format ["%1, %2", getText (_size >> "name"), text (_town select 0)] };
        private _faction = missionNamespace getVariable ["ALife_faction", "civ"];
        private _uid = getPlayerUID player;
        (_house getVariable ["alife_house", []]) params [["_id", ""], ["_ownerUid", ""], ["_ownerName", ""], ["_keys", []], ["_level", 0], ["_garage", false]];
        private _locked = _house getVariable ["alife_houseLocked", false];
        private _open = _house getVariable ["alife_houseOpen", 0];
        private _ask = { params ["_what", "_house"]; [_what, player, _house] remoteExecCall ["ALife_fnc_houseRequest", 2]; };
        private _options = [];
        // Storage: items and cash (a trunk-like window), gear (a crate in Arma's inventory), and for the owner, upgrades.
        private _scale = 1 + _level * getNumber (_cfg >> "Upgrades" >> "addPerLevel");
        private _storageMenu = {
            params ["_house", "_upgrade", "_sub"];
            private _items = [
                ["Items and cash", { ["storage", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _house],
                ["Weapons and gear", { ["gear", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _house]
            ];
            if (_upgrade isNotEqualTo []) then { _items pushBack _upgrade; };
            ["open", "Storage", _items, _sub] call ALife_fnc_radial;
        };
        private _storageSub = format ["Items %1 - gear %2 - level %3 of %4", round (getNumber (_size >> "storage") * _scale), round (getNumber (_size >> "gear") * _scale),
            _level, getNumber (_cfg >> "Upgrades" >> "levels")];

        // For sale.
        if (_id isEqualTo "") exitWith {
            if (_faction != "civ") exitWith { false };
            private _price = getNumber (_size >> "price");
            ["open", "For sale", [
                [format ["Buy for %1 (bank)", _price call _fnc_money], {
                    params ["_house", "_price"];
                    ["open", format ["Buy it for %1?", _price call { "$" + ([_this] call BIS_fnc_numberText) }], [
                        ["Yes, buy it", { ["buy", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _house],
                        ["No", {}, []]
                    ], "From your bank"] call ALife_fnc_radial;
                }, [_house, _price]],
                ["Inventory", { ["openGround"] call ALife_fnc_transfer; }, []]
            ], format ["%1 - storage %2", _name, getNumber (_size >> "storage")]] call ALife_fnc_radial;
            true
        };

        private _mine = _ownerUid == _uid;
        private _hasKey = _mine || { _uid in _keys };
        if (_hasKey) then {
            _options pushBack [["Lock", "Unlock"] select (_locked && { _open == 0 }), _ask, ["lock", _house]];
            private _upgrade = [];
            private _max = getNumber (_cfg >> "Upgrades" >> "levels");
            if (_mine && { _level < _max }) then {
                private _cost = round (getNumber (_size >> "price") * getNumber (_cfg >> "Upgrades" >> "costRate") * (_level + 1));
                private _next = 1 + (_level + 1) * getNumber (_cfg >> "Upgrades" >> "addPerLevel");
                _upgrade = [format ["Upgrade storage (%1)", _cost call _fnc_money], {
                    params ["_house", "_cost", "_items", "_gear", "_level"];
                    ["open", format ["Upgrade to level %1?", _level], [
                        ["Yes, upgrade", { ["upgrade", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _house],
                        ["No", {}, []]
                    ], format ["%1 from your bank: room for %2 items and %3 gear. Not paid back if you sell.", "$" + ([_cost] call BIS_fnc_numberText), _items, _gear]] call ALife_fnc_radial;
                }, [_house, _cost, round (getNumber (_size >> "storage") * _next), round (getNumber (_size >> "gear") * _next), _level + 1]];
            };
            _options pushBack ["Storage", _storageMenu, [_house, _upgrade, _storageSub]];
            if (_garage) then {
                _options pushBack ["Garage", { ["open", _this] call ALife_fnc_garageMenu; }, "house:" + (_house call _fnc_key)];
            } else {
                // Houses don't come with one: the owner builds it, once the storage is upgraded far enough.
                if (_mine) then {
                    private _cost = getNumber (_cfg >> "Garage" >> "price");
                    private _need = getNumber (_cfg >> "Garage" >> "minLevel");
                    _options pushBack [format ["Build a garage (%1)", _cost call _fnc_money], {
                        params ["_house", "_cost", "_need", "_level"];
                        if (_level < _need) exitWith { [format ["Upgrade the storage to level %1 first (Storage > Upgrade).", _need], "warning"] call ALife_fnc_toast; };
                        ["open", "Build a garage?", [
                            ["Yes, build it", { ["buildGarage", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _house],
                            ["No", {}, []]
                        ], format ["%1 from your bank: store and take out your vehicles here. Not paid back if you sell.", "$" + ([_cost] call BIS_fnc_numberText)]] call ALife_fnc_radial;
                    }, [_house, _cost, _need, _level]];
                };
            };
            if (_mine) then {
                private _near = allPlayers select { _x != player && { alive _x } && { _x distance player < 5 } };
                if (_near isNotEqualTo []) then {
                    _options pushBack ["Give a key", {
                        params ["_house", "_near"];
                        ["open", "Give a key to", (_near select [0, 8]) apply {
                            [_x getVariable ["alife_name", name _x], { ["giveKey", player, _this select 0, _this select 1] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, [_house, _x]]
                        }, "They can get in, use the storage and spawn here"] call ALife_fnc_radial;
                    }, [_house, _near]];
                };
                if (_keys isNotEqualTo []) then {
                    _options pushBack ["Change the locks", {
                        ["open", "Change the locks?", [
                            ["Yes, change them", { ["changeLocks", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _this],
                            ["No", {}, []]
                        ], "Every key you've given stops working"] call ALife_fnc_radial;
                    }, _house];
                };
                _options pushBack ["Sell", {
                    ["open", "Sell it?", [
                        ["Yes, sell it", { ["sell", player, _this] remoteExecCall ["ALife_fnc_houseRequest", 2]; }, _this],
                        ["No", {}, []]
                    ], format ["You get back %1%2 of what you paid. Empty both storages first.", round (getNumber (missionConfigFile >> "CfgHouses" >> "sellRate") * 100), "%"]] call ALife_fnc_radial;
                }, _house];
            };
        } else {
            if (_faction == "civ" && { _open == 1 }) then { _options pushBack ["Storage", _storageMenu, [_house, [], _storageSub]]; };
            if (_faction == "cop") then {
                if (_open == 2) then {
                    _options pushBack ["Search the storage", _ask, ["search", _house]];
                } else {
                    _options pushBack ["Raid (owner must be wanted)", _ask, ["raid", _house]];
                };
            };
            if (_faction == "civ" && { _open == 0 } && { _locked }) then {
                _options pushBack ["Break in (Bolt Cutters)", _ask, ["breakIn", _house]];
            };
        };
        if (count _options < 8) then { _options pushBack ["Inventory", { ["openGround"] call ALife_fnc_transfer; }, []]; };
        private _status = switch (true) do {
            case (_open == 1): { "Broken into" };
            case (_open == 2): { "Raided by police" };
            case _locked: { "Locked" };
            default { "Unlocked" };
        };
        private _what = ["house", "garage"] select (getText (_size >> "kind") == "garage");
        ["open", [format ["%1's %2", _ownerName, _what], "Your " + _what] select _mine, _options, format ["%1 - %2", _name, _status]] call ALife_fnc_radial;
        true
    };

    case "progress": {
        _arg params [["_house", objNull], ["_seconds", 10], ["_text", ""]];
        if (!isNil "ALife_using" || { isNull _house }) exitWith {};
        ALife_using = true;
        [_house, _seconds, _text] spawn {
            params ["_house", "_seconds", "_text"];
            private _start = getPosATL player;
            private _began = diag_tickTime;
            private _done = false;
            "ALife_progress" cutRsc ["ALife_Progress", "PLAIN", 0, false];
            player playMoveNow "AinvPknlMstpSnonWnonDnon_medic1";
            while { true } do {
                private _elapsed = diag_tickTime - _began;
                private _d = uiNamespace getVariable ["ALife_Progress", displayNull];
                if (!isNull _d) then {
                    (_d displayCtrl 9201) ctrlSetText _text;
                    (_d displayCtrl 9202) progressSetPosition (_elapsed / _seconds);
                };
                if (_elapsed >= _seconds) exitWith { _done = true; };
                if (!alive player || { player getVariable ["alife_downed", false] } || { player getVariable ["alife_restrained", false] } || { player distance _start > 1.5 }) exitWith {};
                if ((animationState player) find "ainvpknlmstpsnonwnondnon_medic" != 0 && { _elapsed > 2 }) then { player playMoveNow "AinvPknlMstpSnonWnonDnon_medic1"; };
                sleep 0.1;
            };
            "ALife_progress" cutText ["", "PLAIN"];
            if (alive player) then { player playMoveNow "AinvPknlMstpSnonWnonDnon_medicEnd"; };
            ALife_using = nil;
            if (_done) then { ["finish", player, _house] remoteExecCall ["ALife_fnc_houseRequest", 2]; } else { ["Stopped.", "warning"] call ALife_fnc_toast; };
        };
    };

    case "alarm": {
        _arg params [["_id", ""], ["_on", false], ["_pos", [0, 0, 0]], ["_text", ""]];
        private _m = "alife_house_alarm_" + _id;
        deleteMarkerLocal _m;
        if (!_on) exitWith {};
        createMarkerLocal [_m, _pos];
        _m setMarkerTypeLocal "mil_warning";
        _m setMarkerColorLocal "ColorRed";
        _m setMarkerTextLocal "House break-in";
        [_text, "error", "Break-in", 15] call ALife_fnc_toast;
    };

    case "markers": {
        { deleteMarkerLocal _x; } forEach (missionNamespace getVariable ["ALife_houseMarkers", []]);
        ALife_houseMarkers = [];
        {
            _x params [["_id", ""], ["_name", ""], ["_pos", [0, 0, 0]], ["_owned", false]];
            private _m = createMarkerLocal ["alife_myhouse_" + _id, _pos];
            _m setMarkerTypeLocal "mil_flag";
            _m setMarkerColorLocal (["ColorYellow", "ColorGreen"] select _owned);
            _m setMarkerTextLocal ([format ["%1 (key)", _name], _name] select _owned);
            ALife_houseMarkers pushBack _m;
        } forEach ((missionNamespace getVariable ["ALife_phone", createHashMap]) getOrDefault ["houses", []]);
    };
};
