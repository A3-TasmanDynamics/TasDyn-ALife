/*
    ALife_fnc_garageMenu (client)

    The garage window (ui\garage.hpp) at a garage NPC (CfgGarage >> Places)
    or a house: your vehicles of the kinds it keeps (land / air / ship) for
    the faction you're playing, with their plate and where they are (in
    the garage, out, impounded + the release fee). Take one out (it appears
    at the garage's spawn point) or store one of yours parked nearby. The
    server does it all (ALife_fnc_garage) and sends the list back.

    Staff open it for another player from the admin menu ("Their
    vehicles"): every vehicle they own, in all their garages (the faction
    is shown), with Pull out (next to you) and Send to garage.

    Modes:
        ["open", placement]
        ["openAdmin", [uid, name]]
        ["onLoad", display]
        ["list", rows]          - from the server: [[id, class, plate, status, fee(, faction)], ...]
        ["select"]
        ["retrieve"] / ["store"] / ["sell"] (twice: the second confirms)
*/

#define IDD 5900
#define IDC_TITLE 5901
#define IDC_BALANCE 5902
#define IDC_DETAILS 5903
#define IDC_LIST 5910

params ["_mode", ["_arg", ""]];

private _display = findDisplay IDD;
private _place = missionNamespace getVariable ["ALife_garagePlace", ""];
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };
private _name = { private _n = getText (configFile >> "CfgVehicles" >> _this >> "displayName"); [_this, _n] select (_n != "") };
private _statusText = {
    params ["_status", "_fee"];
    switch (_status) do {
        case "garaged": { "In the garage" };
        case "spawned": { "Out" };
        case "impounded": { format ["Impounded (%1)", _fee call _fnc_money] };
        default { _status };
    };
};

private _admin = missionNamespace getVariable ["ALife_garageAdmin", []]; // [uid, name] in staff mode

// Prototype: the garage as a web page (ui\web\garage.html, src\ui-web;
// ALife_fnc_webUI) when CfgALife >> webGarage is 1 -- and always for the
// server owners, to test it. Everyone else gets this dialog.
private _fnc_web = {
    getNumber (missionConfigFile >> "CfgALife" >> "webGarage") == 1
        || { (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners") }
};
// One row for the web page: { id, name, plate, status, fee, sell, trunk, kind }.
private _fnc_webRow = {
    _this params ["_id", "_class", "_plate", "_status", "_fee", "", ["_sell", 0]];
    createHashMapFromArray [["id", _id], ["name", _class call _name], ["plate", _plate], ["status", _status], ["fee", _fee], ["sell", _sell],
        ["trunk", getNumber (missionConfigFile >> "CfgVehicles" >> _class >> "trunk")],
        ["kind", switch (true) do { case (_class isKindOf "Ship"): { "ship" }; case (_class isKindOf "Air"): { "air" }; case (_class isKindOf "LandVehicle"): { "land" }; default { "" }; }]]
};

switch (_mode) do {
    case "openAdmin": {
        if (dialog) then { closeDialog 0; };
        ALife_garageAdmin = _arg;
        ALife_garagePlace = "";
        ALife_garageRows = [];
        createDialog "ALife_Garage";
    };

    case "open": {
        if (call _fnc_web) exitWith {
            ALife_garageAdmin = [];
            ALife_garagePlace = _arg;
            ALife_garageRows = [];
            ["open", ["garage", { ["web", _this] call ALife_fnc_garageMenu; }]] call ALife_fnc_webUI;
        };
        if (dialog) then { closeDialog 0; };
        ALife_garageAdmin = [];
        ALife_garagePlace = _arg;
        ALife_garageRows = [];
        createDialog "ALife_Garage";
    };

    // The web page's requests: [type, hashmap] (ALife_fnc_webUI). The server checks them all again.
    case "web": {
        _arg params [["_type", ""], ["_msg", createHashMap]];
        private _id = _msg getOrDefault ["id", ""];
        if !(_id isEqualType "") then { _id = ""; };
        switch (_type) do {
            case "ready": {
                private _atHouse = (_place select [0, 6]) == "house:";
                private _cfg = missionConfigFile >> "CfgGarage";
                private _kinds = if (_atHouse) then { getArray (_cfg >> "houseKinds") } else { getArray (_cfg >> "Places" >> _place >> "kinds") };
                private _title = if (_atHouse) then { "House Garage" } else { getText (_cfg >> "Places" >> _place >> "name") };
                ["send", ["init", [
                    ["title", [_title, "Garage"] select (_title == "")],
                    ["keeps", (_kinds apply { ["cars and trucks", "aircraft", "boats"] select ((["land", "air", "ship"] find _x) max 0) }) joinString ", "],
                    ["atHouse", _atHouse],
                    ["bank", _data getOrDefault ["bank", 0]]
                ]]] call ALife_fnc_webUI;
                [player, "list", _place] remoteExecCall ["ALife_fnc_garage", 2];
            };
            case "retrieve": { if (_id != "") then { [player, "retrieve", _place, _id] remoteExecCall ["ALife_fnc_garage", 2]; }; };
            case "sell": { if (_id != "") then { [player, "sell", _place, _id] remoteExecCall ["ALife_fnc_garage", 2]; }; };
            case "store": { [player, "store", _place] remoteExecCall ["ALife_fnc_garage", 2]; };
        };
    };

    case "onLoad": {
        _display = _arg;
        (_display displayCtrl IDC_TITLE) ctrlSetText (if (_admin isEqualTo []) then {
            if ((_place select [0, 6]) == "house:") exitWith { "HOUSE GARAGE" };
            private _n = getText (missionConfigFile >> "CfgGarage" >> "Places" >> _place >> "name");
            toUpper ([_n, "Garage"] select (_n == ""))
        } else { "GARAGE: " + toUpper (_admin select 1) });
        ALife_garageSell = [];
        if (_admin isNotEqualTo []) then {
            (_display displayCtrl 5920) ctrlSetText "Pull out";
            (_display displayCtrl 5921) ctrlSetText "Send to garage";
            (_display displayCtrl 5922) ctrlShow false; // staff don't sell for them
        };
        (_display displayCtrl IDC_BALANCE) ctrlSetStructuredText parseText format [
            "<t align='right'><t color='#8b98b3'>Bank </t><t font='RobotoCondensedBold'>%1</t></t>", (_data getOrDefault ["bank", 0]) call _fnc_money];
        (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText "<t color='#8b98b3'>Loading the vehicles...</t>";
        if (_admin isEqualTo []) then {
            [player, "list", _place] remoteExecCall ["ALife_fnc_garage", 2];
        } else {
            [player, "adminList", _admin select 0] remoteExecCall ["ALife_fnc_garage", 2];
        };
    };

    case "list": {
        ALife_garageRows = _arg;
        if (["isOpen", "garage"] call ALife_fnc_webUI) exitWith {
            ["send", ["list", [["bank", _data getOrDefault ["bank", 0]], ["rows", _arg apply { _x call _fnc_webRow }]]]] call ALife_fnc_webUI;
        };
        if (isNull _display) exitWith {};
        (_display displayCtrl IDC_BALANCE) ctrlSetStructuredText parseText format [
            "<t align='right'><t color='#8b98b3'>Bank </t><t font='RobotoCondensedBold'>%1</t></t>", (_data getOrDefault ["bank", 0]) call _fnc_money];
        private _list = _display displayCtrl IDC_LIST;
        private _keep = _list lnbData [(lnbCurSelRow _list) max 0, 0];
        lnbClear _list;
        {
            _x params ["_id", "_class", "_plate", "_status", "_fee", ["_scope", ""]];
            private _where = [_status, _fee] call _statusText;
            if (_scope != "") then { _where = format ["%1 - %2", switch (_scope) do { case "cop": { "Police" }; case "medic": { "EMS" }; default { "Civ" }; }, _where]; };
            private _row = _list lnbAddRow [_class call _name, _plate, _where];
            _list lnbSetData [[_row, 0], _id];
            _list lnbSetPicture [[_row, 0], getText (configFile >> "CfgVehicles" >> _class >> "picture")];
            _list lnbSetColor [[_row, 2], switch (_status) do {
                case "impounded": { [0.97, 0.44, 0.41, 1] };
                case "spawned": { [0.545, 0.596, 0.702, 1] };
                default { [0.29, 0.81, 0.59, 1] };
            }];
            if (_id == _keep) then { _list lnbSetCurSelRow _row; };
        } forEach _arg;
        if (_arg isEqualTo []) exitWith {
            (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText (["<t color='#8b98b3'>You don't have any vehicles for this faction yet. Buy one at the shop here.</t>", "<t color='#8b98b3'>They don't own any vehicles.</t>"] select (_admin isNotEqualTo []));
        };
        if (lnbCurSelRow _list < 0) then { _list lnbSetCurSelRow 0; };
        ["select"] call ALife_fnc_garageMenu;
    };

    case "select": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        if (_row < 0) exitWith {};
        private _id = _list lnbData [_row, 0];
        private _i = ALife_garageRows findIf { (_x select 0) == _id };
        if (_i < 0) exitWith {};
        (ALife_garageRows select _i) params ["", "_class", "_plate", "_status", "_fee", "", ["_sell", 0]];
        ALife_garageSell = []; // a new pick: Sell asks again
        if (_admin isNotEqualTo []) exitWith {
            (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText format [
                "<t font='RobotoCondensedBold'>%1</t>  <t color='#8b98b3'>%2</t><br/><t color='#8b98b3'>Pull out: it appears in front of you (no fee). Send to garage: back in their garage, from the map or the impound.</t>",
                _class call _name, _plate];
        };
        private _trunk = getNumber (missionConfigFile >> "CfgVehicles" >> _class >> "trunk");
        (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText format [
            "<t font='RobotoCondensedBold'>%1</t>  <t color='#8b98b3'>%2%3</t><br/><t color='#8b98b3'>%4</t>",
            _class call _name, _plate, if (_trunk > 0) then { format ["   Trunk %1", _trunk] } else { "" },
            switch (_status) do {
                case "garaged": { format ["Take it out and it appears at the spawn point, locked, with what's in its trunk.%1", ["", format ["<br/>Sell it back here for <t color='#fbbf24'>%1</t> (into your bank).", _sell call _fnc_money]] select (_sell > 0)] };
                case "spawned": { "It's out somewhere on the map. Store it at any garage to bring it back here." };
                case "impounded": { format ["The police impounded it. Pay %1 from your bank to take it out.", _fee call _fnc_money] };
                default { "" };
            }];
    };

    case "retrieve": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        if (_row < 0 || { ALife_garageRows isEqualTo [] }) exitWith { ["Pick a vehicle first.", "warning"] call ALife_fnc_toast; };
        if (_admin isNotEqualTo []) exitWith { [player, "adminPull", _admin select 0, _list lnbData [_row, 0]] remoteExecCall ["ALife_fnc_garage", 2]; };
        [player, "retrieve", _place, _list lnbData [_row, 0]] remoteExecCall ["ALife_fnc_garage", 2];
    };

    case "sell": {
        // The first press says what it pays; a second press on the same vehicle within 8 s sells it.
        if (isNull _display || { _admin isNotEqualTo [] }) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        if (_row < 0 || { ALife_garageRows isEqualTo [] }) exitWith { ["Pick a vehicle first.", "warning"] call ALife_fnc_toast; };
        private _id = _list lnbData [_row, 0];
        private _i = ALife_garageRows findIf { (_x select 0) == _id };
        if (_i < 0) exitWith {};
        (ALife_garageRows select _i) params ["", "_class", "_plate", "_status", "", "", ["_sell", 0]];
        if (_status != "garaged") exitWith { [["It has to be in the garage to sell it.", "Get it out of the impound first."] select (_status == "impounded"), "warning"] call ALife_fnc_toast; };
        if (_sell <= 0) exitWith { ["That vehicle can't be sold here.", "warning"] call ALife_fnc_toast; };
        private _pending = missionNamespace getVariable ["ALife_garageSell", []];
        if ((_pending param [0, ""]) == _id && { diag_tickTime - (_pending param [1, -10]) < 8 }) exitWith {
            ALife_garageSell = [];
            [player, "sell", _place, _id] remoteExecCall ["ALife_fnc_garage", 2];
        };
        ALife_garageSell = [_id, diag_tickTime];
        (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText format [
            "<t font='RobotoCondensedBold'>Sell your %1 (%2) for <t color='#fbbf24'>%3</t>?</t><br/><t color='#8b98b3'>Press Sell again to confirm. It's gone for good; the money goes into your bank.</t>",
            _class call _name, _plate, _sell call _fnc_money];
    };

    case "store": {
        if (_admin isNotEqualTo []) exitWith {
            private _list = _display displayCtrl IDC_LIST;
            private _row = lnbCurSelRow _list;
            if (_row < 0 || { ALife_garageRows isEqualTo [] }) exitWith { ["Pick a vehicle first.", "warning"] call ALife_fnc_toast; };
            [player, "adminStore", _admin select 0, _list lnbData [_row, 0]] remoteExecCall ["ALife_fnc_garage", 2];
        };
        [player, "store", _place] remoteExecCall ["ALife_fnc_garage", 2];
    };
};
