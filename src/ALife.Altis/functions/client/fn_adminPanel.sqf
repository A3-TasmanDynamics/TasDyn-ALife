/*
    ALife_fnc_adminPanel (client)

    The admin panel (ui\adminPanel.hpp): Left Shift + F1 (CfgALife >>
    adminKey; also on the death and spawn screens) or the phone's Admin
    app. A panel on the right of the screen with every admin tool the staff
    member has permission for, as rows under headings (Self, Players,
    Vehicles, Server):

      - a row with nothing to fill in runs when clicked (God Mode, Map
        Teleport, Repair Vehicle...); the toggles show ON while they're on;
      - a row with a chevron opens to show its inputs (Target, Reason,
        Length...) and a Confirm button; one row is open at a time;
      - the star makes a row a favourite: favourites are listed first
        (saved in the profile, so they stay);
      - the search box at the top filters the rows by name;
      - Players opens the player window (ALife_fnc_admin): the searchable
        player list with everything about the selected player.

    Permissions are the staff member's website ones (owners have all); the
    server checks every action again and logs it (ALife_fnc_adminAction).
    Actions are done by ALife_fnc_admin "exec", shared with the player
    window. Delete Vehicle and Self Disconnect need a second click.

    Everything is sized in 1080p pixels (* _k) so it looks the same at any
    resolution and UI size. Images: ui\admin\*.paa, drawn by
    tools/phone_icons/make_admin.py (the sizes there match these).

    Modes:
        ["open"] / ["hotkey"] (open / close; returns true when handled)
        ["onLoad", display] / ["build"] (lay the rows out again)
        ["click", id]  - a row: run it, or open / close its inputs
        ["fav", id]    - star / unstar a row
        ["run", id]    - an open row's Confirm
*/

#define IDD 6200
#define IDC_FILL 6201
#define IDC_LINE 6202
#define IDC_TITLE 6203
#define IDC_CLOSE 6204
#define IDC_SEARCHFIELD 6205
#define IDC_SEARCHICON 6206
#define IDC_SEARCH 6207
#define IDC_SEARCHHINT 6208
#define IDC_LIST 6210

// Sizes, in 1080p pixels.
#define PANEL_W 360
#define PANEL_H 700
#define PANEL_MARGIN 40
#define PAD 20
#define LIST_Y 100
#define ROW_W 320
#define ROW_H 32
#define ROW_GAP 6
#define HEAD_H 26
#define FIELD_W 296
#define FIELD_H 28
#define CODE_H 84
#define LABEL_H 20
#define BUTTON_W 140
#define TEXT 17
#define PX(n) ((n) * _k * pixelW)
#define PY(n) ((n) * _k * pixelH)

params [["_mode", ""], ["_arg", ""]];

// Kept in uiNamespace: findDisplay doesn't find a dialog until its onLoad
// has finished (so the rows were only laid out once you typed a search).
private _display = uiNamespace getVariable ["ALife_adminPanelDisplay", displayNull];
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _perms = _data getOrDefault ["perms", []];
private _owner = (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners");
private _can = {
    _owner || { _this in _perms }
    || { _this == "whitelist" && { "players.edit_police" in _perms || { "players.edit_medic" in _perms } } }
};
private _k = safezoneH / pixelH / 1080;

// [id, label, permission, heading, inputs]. Inputs: _inputDefs.
private _rows = [
    ["god", "God Mode", "game.self", "self", []],
    ["invisible", "Invisible", "game.self", "self", []],
    ["mapTeleport", "Map Teleport", "game.teleport", "self", []],
    ["selfRevive", "Self Revive", "game.heal", "self", []],
    ["freecam", "Free Cam", "game.spectate", "self", []],
    ["arsenal", "Virtual Arsenal", "game.spawn", "self", []],
    ["markers", "Player Markers", "game.markers", "self", []],
    ["stopSpectate", "Stop Spectating", "game.spectate", "self", []],
    ["disconnect", "Self Disconnect", "game.admin", "self", []],
    ["players", "Players", "game.admin", "players", []],
    ["reviveNear", "Revive Near Players", "game.heal", "players", []],
    ["reviveAll", "Revive All Players", "game.heal", "players", []],
    ["message", "Message", "game.admin", "players", ["target", "message"]],
    ["warn", "Warn", "game.warn", "players", ["target", "reason"]],
    ["goto", "Teleport To", "game.teleport", "players", ["target"]],
    ["bring", "Bring", "game.teleport", "players", ["target"]],
    ["spectate", "Spectate", "game.spectate", "players", ["target"]],
    ["eject", "Eject From Vehicle", "game.teleport", "players", ["target"]],
    ["heal", "Heal / Revive", "game.heal", "players", ["target"]],
    ["freeze", "Freeze / Unfreeze", "game.freeze", "players", ["target"]],
    ["giveArsenal", "Give Virtual Arsenal", "game.spawn", "players", ["target"]],
    ["kick", "Kick", "game.kick", "players", ["target", "reason"]],
    ["ban", "Ban", "bans.issue", "players", ["target", "reason", "ban"]],
    ["banId", "Ban ID", "bans.issue", "players", ["uid", "reason", "ban"]],
    ["giveCar", "Give Vehicle", "game.spawn", "players", ["target", "car", "deliver"]],
    ["giveLicence", "Give License", "game.spawn", "players", ["target", "licence"]],
    ["whitelist", "Give Whitelist", "whitelist", "players", ["target", "dept", "level"]],
    ["giveCash", "Give Cash", "game.spawn", "players", ["target", "amount"]],
    ["compensate", "Compensate", "players.compensate", "players", ["target", "reason", "amount", "account"]],
    ["give", "Give Item", "game.spawn", "players", ["target", "item", "amount"]],
    ["vehicles", "Their Vehicles", "game.vehicles", "players", ["target"]],
    ["spawnVehicle", "Vehicle Spawn", "game.spawn", "vehicles", ["vehicle"]],
    ["repair", "Repair Vehicle", "game.vehicles", "vehicles", []],
    ["refuel", "Refuel Vehicle", "game.vehicles", "vehicles", []],
    ["unflip", "Unflip Vehicle", "game.vehicles", "vehicles", []],
    ["deleteVeh", "Delete Vehicle", "game.vehicles", "vehicles", []],
    ["announce", "Mass Message", "announce.post", "server", ["message"]],
    ["time", "Change Time (GLOBAL)", "server.control", "server", ["hour"]],
    ["weather", "Change Weather (GLOBAL)", "server.control", "server", ["weather"]],
    ["console", "Admin Console", "dev.tools", "server", ["code", "where"]]
];
private _headings = [["self", "SELF"], ["players", "PLAYERS"], ["vehicles", "VEHICLES"], ["server", "SERVER"]];
// name: [label, kind (combo / edit / code)]
private _inputDefs = createHashMapFromArray [
    ["target", ["Target (Required)", "combo"]],
    ["message", ["Message (Required)", "edit"]],
    ["reason", ["Reason (Required)", "edit"]],
    ["uid", ["Steam64 ID (Required)", "edit"]],
    ["ban", ["Length", "combo"]],
    ["amount", ["Amount (Required)", "edit"]],
    ["account", ["Bank account", "combo"]],
    ["licence", ["Licence (taken away if they have it)", "combo"]],
    ["item", ["Item", "combo"]],
    ["car", ["Vehicle", "combo"]],
    ["deliver", ["Deliver to", "combo"]],
    ["weather", ["Weather", "combo"]],
    ["vehicle", ["Vehicle (spawns in front of you)", "combo"]],
    ["dept", ["Department", "combo"]],
    ["level", ["Level (0 removes it)", "combo"]],
    ["hour", ["Time of day", "combo"]],
    ["code", ["Code (Required; logged in full)", "code"]],
    ["where", ["Run on", "combo"]]
];
private _toggles = ["god", "invisible", "markers"];
private _fnc_on = {
    switch (_this) do {
        case "god": { missionNamespace getVariable ["ALife_adminGod", false] };
        case "invisible": { isObjectHidden player };
        case "markers": { missionNamespace getVariable ["ALife_adminMarkers", false] };
        default { false };
    }
};

// What's typed / picked in the open row, kept while the rows are laid out again.
private _fnc_save = {
    private _values = missionNamespace getVariable ["ALife_apValues", createHashMap];
    {
        if (!isNull _y) then {
            _values set [_x, if (ctrlType _y == 4) then { private _s = lbCurSel _y; if (_s < 0) then { "" } else { _y lbData _s } } else { ctrlText _y }];
        };
    } forEach (missionNamespace getVariable ["ALife_apInputs", createHashMap]);
    ALife_apValues = _values;
};

// A combo's choices: [[text, data], ...] and the default's data.
private _fnc_choices = {
    switch (_this) do {
        case "target": {
            private _players = [allPlayers, [], { toLower (_x getVariable ["alife_name", name _x]) }] call BIS_fnc_sortBy;
            [[["Select Target (Required)", ""]] + (_players apply {
                private _f = switch ([side group _x] call ALife_fnc_sideToFaction) do { case "cop": { "Police" }; case "medic": { "EMS" }; default { "Civilian" }; };
                [format ["%1  (%2)%3", _x getVariable ["alife_name", name _x], _f, ["", " - you"] select (_x == player)], getPlayerUID _x]
            }), ""]
        };
        case "ban": {
            [[[60, "1 hour"], [1440, "1 day"], [4320, "3 days"], [10080, "7 days"], [43200, "30 days"], [0, "Permanent"]]
                select { (_x select 0) > 0 || { "bans.permanent" call _can } } apply { [_x select 1, str (_x select 0)] }, "1440"]
        };
        case "account": { [[["Civilian bank", "civ"], ["Police bank", "cop"], ["EMS bank", "medic"]], "civ"] };
        case "licence": { [("true" configClasses (missionConfigFile >> "CfgLicences")) apply { [getText (_x >> "displayName"), configName _x] }, ""] };
        case "item": {
            private _items = ("true" configClasses (missionConfigFile >> "CfgItems")) apply { [getText (_x >> "displayName"), configName _x] };
            _items sort true;
            [_items, ""]
        };
        case "car";
        case "vehicle": {
            // Everything the vehicle shops sell (CarShops), by name.
            private _out = [];
            private _seen = [];
            {
                private _side = switch (getText (_x >> "side")) do { case "cop": { "Police" }; case "medic": { "EMS" }; default { "Civilian" }; };
                {
                    private _class = _x param [0, ""];
                    if (_class != "" && { !(_class in _seen) } && { isClass (configFile >> "CfgVehicles" >> _class) }) then {
                        _seen pushBack _class;
                        private _name = _x param [1, ""];
                        if (_name == "") then { _name = getText (configFile >> "CfgVehicles" >> _class >> "displayName"); };
                        _out pushBack [format ["%1  (%2)", _name, _side], _class];
                    };
                } forEach ([_x, "vehicles"] call ALife_fnc_shopRows);
            } forEach ("true" configClasses (missionConfigFile >> "CarShops"));
            _out sort true;
            [_out, ""]
        };
        case "dept": {
            private _out = [];
            if ("players.edit_police" call _can) then { _out pushBack ["Police", "cop"]; };
            if ("players.edit_medic" call _can) then { _out pushBack ["EMS", "medic"]; };
            [_out, ""]
        };
        case "level": {
            private _out = [];
            for "_i" from 0 to 10 do { _out pushBack [["Level " + str _i, "0 - not whitelisted"] select (_i == 0), str _i]; };
            [_out, "1"]
        };
        case "hour": {
            private _out = [];
            for "_i" from 0 to 23 do { _out pushBack [format ["%1%2:00", ["", "0"] select (_i < 10), _i], str _i]; };
            [_out, "12"]
        };
        case "where": { [[["Local (your game)", "local"], ["Server", "server"]], "local"] };
        case "deliver": { [[["Next to them (theirs, locked)", "near"], ["Their garage", "garage"]], "near"] };
        case "weather": { [[["Clear", "clear"], ["Cloudy", "cloudy"], ["Rain", "rain"], ["Storm", "storm"], ["Fog", "fog"]], "clear"] };
        default { [[], ""] };
    }
};

switch (_mode) do {
    case "open": {
        if !("game.admin" call _can) exitWith { ["You're not on the staff team.", "warning"] call ALife_fnc_toast; };
        // The death / spawn screens stay underneath; anything else is closed.
        if (dialog && { isNull (findDisplay 4900) } && { isNull (findDisplay 4800) }) then { closeDialog 0; };
        createDialog "ALife_AdminPanel";
    };

    case "hotkey": {
        if !("game.admin" call _can) exitWith { false };
        if (!isNull _display) exitWith { _display closeDisplay 2; true };
        ["open"] call ALife_fnc_adminPanel;
        true
    };

    case "onLoad": {
        _display = _arg;
        uiNamespace setVariable ["ALife_adminPanelDisplay", _display];
        ALife_adminPanelOpen = true;
        ALife_apInputs = createHashMap;
        ALife_apCtrls = [];
        ALife_apSearch = "";
        // Shift + F1 again closes it (this screen takes the keyboard).
        _display displayAddEventHandler ["KeyDown", {
            params ["_d", "_key", "_shift", "_ctrl", "_alt"];
            if (_shift && { !_ctrl } && { !_alt } && { _key == getNumber (missionConfigFile >> "CfgALife" >> "adminKey") }) exitWith { _d closeDisplay 2; true };
            false
        }];
        // On the right, centred top to bottom.
        private _x0 = safezoneX + safezoneW - PX(PANEL_MARGIN + PANEL_W);
        private _y0 = safezoneY + (safezoneH - PY(PANEL_H)) / 2;
        {
            _x params ["_idc", "_cx", "_cy", "_cw", "_ch"];
            private _c = _display displayCtrl _idc;
            _c ctrlSetPosition [_x0 + PX(_cx), _y0 + PY(_cy), PX(_cw), PY(_ch)];
            _c ctrlCommit 0;
        } forEach [
            [IDC_FILL, 0, 0, PANEL_W, PANEL_H],
            [IDC_LINE, 0, 0, PANEL_W, PANEL_H],
            [IDC_TITLE, PAD, 14, 240, 34],
            [IDC_CLOSE, PANEL_W - PAD - 18, 22, 18, 18],
            [IDC_SEARCHFIELD, PAD, 56, ROW_W, 32],
            [IDC_SEARCH, PAD + 8, 58, ROW_W - 44, 28],
            [IDC_SEARCHHINT, PAD + 12, 58, ROW_W - 48, 28],
            [IDC_SEARCHICON, PAD + ROW_W - 28, 64, 16, 16],
            [IDC_LIST, PAD, LIST_Y, ROW_W + 14, PANEL_H - LIST_Y - 16]
        ];
        (_display displayCtrl IDC_TITLE) ctrlSetFontHeight PY(24);
        (_display displayCtrl IDC_SEARCH) ctrlSetFontHeight PY(TEXT);
        (_display displayCtrl IDC_SEARCHHINT) ctrlSetFontHeight PY(TEXT);
        (_display displayCtrl IDC_SEARCH) ctrlAddEventHandler ["KeyUp", {
            params ["_edit"];
            ((ctrlParent _edit) displayCtrl 6208) ctrlShow (ctrlText _edit == ""); // the "Search..." hint
            // Only when the text changed (not Shift, arrows...).
            if (ctrlText _edit == (missionNamespace getVariable ["ALife_apSearch", ""])) exitWith {};
            ALife_apSearch = ctrlText _edit;
            ALife_apOpen = "";
            ["build"] call ALife_fnc_adminPanel;
        }];
        ["build"] call ALife_fnc_adminPanel;
        // Type to search straight away.
        ctrlSetFocus (_display displayCtrl IDC_SEARCH);
    };

    case "build": {
        if (isNull _display) exitWith {};
        call _fnc_save;
        private _group = _display displayCtrl IDC_LIST;
        private _scroll = ctrlScrollValues _group;
        { ctrlDelete _x; } forEach (missionNamespace getVariable ["ALife_apCtrls", []]);
        ALife_apCtrls = [];
        ALife_apInputs = createHashMap;
        private _values = missionNamespace getVariable ["ALife_apValues", createHashMap];
        private _search = toLower ctrlText (_display displayCtrl IDC_SEARCH);
        private _favs = profileNamespace getVariable ["ALife_adminFavs", []];
        private _open = missionNamespace getVariable ["ALife_apOpen", ""];
        private _y = 0;
        // A control in the list: [class, [x, y, w, h] in 1080p pixels].
        private _fnc_new = {
            params ["_class", "_pos"];
            _pos params ["_cx", "_cy", "_cw", "_ch"];
            private _c = _display ctrlCreate [_class, -1, _group];
            _c ctrlSetPosition [PX(_cx), PY(_cy), PX(_cw), PY(_ch)];
            _c ctrlCommit 0;
            ALife_apCtrls pushBack _c;
            _c
        };
        private _fnc_picture = {
            params ["_image", "_pos", "_colour"];
            private _c = ["ALife_AP_Picture", _pos] call _fnc_new;
            _c ctrlSetText format ["ui\admin\%1_ca.paa", _image];
            _c ctrlSetTextColor _colour;
            _c
        };

        // Favourites first, then each heading's rows.
        private _visible = _rows select { (_x select 2) call _can && { _search == "" || { (toLower (_x select 1)) find _search >= 0 } } };
        private _sections = [];
        private _favRows = _visible select { (_x select 0) in _favs };
        if (_favRows isNotEqualTo []) then { _sections pushBack ["FAVOURITES", _favRows]; };
        {
            _x params ["_key", "_title"];
            private _list = _visible select { (_x select 3) == _key && { !((_x select 0) in _favs) } };
            if (_list isNotEqualTo []) then { _sections pushBack [_title, _list]; };
        } forEach _headings;
        if (_sections isEqualTo []) then {
            private _t = ["ALife_AP_Text", [0, 0, ROW_W, ROW_H]] call _fnc_new;
            _t ctrlSetFontHeight PY(TEXT);
            _t ctrlSetTextColor [1, 1, 1, 0.5];
            _t ctrlSetText "Nothing matches.";
        };

        {
            _x params ["_title", "_list"];
            private _h = ["ALife_AP_Text", [2, _y, ROW_W, HEAD_H]] call _fnc_new;
            _h ctrlSetFont "PuristaMedium";
            _h ctrlSetFontHeight PY(14);
            _h ctrlSetTextColor [0.6, 0.66, 0.78, 1];
            _h ctrlSetText _title;
            _y = _y + HEAD_H;
            {
                _x params ["_id", "_label", "", "", "_inputs"];
                private _isOpen = _id == _open && { _inputs isNotEqualTo [] };
                // The row's height: its inputs and Confirm when it's open.
                private _rowH = ROW_H;
                if (_isOpen) then {
                    { _rowH = _rowH + LABEL_H + ([FIELD_H, CODE_H] select (((_inputDefs get _x) select 1) == "code")) + 6; } forEach _inputs;
                    _rowH = _rowH + FIELD_H + 16;
                };
                // The outline (and a faint fill when open).
                if (_isOpen) then {
                    private _fill = [1, 1, 1, 0.05];
                    ["cap_top_fill", [0, _y, ROW_W, 16], _fill] call _fnc_picture;
                    private _mid = ["ALife_AP_Text", [0, _y + 16, ROW_W, _rowH - 32]] call _fnc_new;
                    _mid ctrlSetBackgroundColor _fill;
                    ["cap_bottom_fill", [0, _y + _rowH - 16, ROW_W, 16], _fill] call _fnc_picture;
                    private _line = [1, 1, 1, 0.9];
                    ["cap_top_line", [0, _y, ROW_W, 16], _line] call _fnc_picture;
                    {
                        private _side = ["ALife_AP_Text", [_x, _y + 16, 1.5, _rowH - 32]] call _fnc_new;
                        _side ctrlSetBackgroundColor _line;
                    } forEach [0, ROW_W - 1.5];
                    ["cap_bottom_line", [0, _y + _rowH - 16, ROW_W, 16], _line] call _fnc_picture;
                } else {
                    ["row_line", [0, _y, ROW_W, ROW_H], [1, 1, 1, 0.55]] call _fnc_picture;
                };
                // Right: ON for a toggle that's on, a chevron for inputs.
                if (_id in _toggles && { _id call _fnc_on }) then {
                    private _on = ["ALife_AP_Text", [ROW_W - 44, _y, 36, ROW_H]] call _fnc_new;
                    _on ctrlSetFont "PuristaMedium";
                    _on ctrlSetFontHeight PY(14);
                    _on ctrlSetTextColor [0.29, 0.81, 0.59, 1];
                    _on ctrlSetText "ON";
                };
                if (_inputs isNotEqualTo []) then {
                    [["chevron_down", "chevron_up"] select _isOpen, [ROW_W - 30, _y + 8, 16, 16], [1, 1, 1, 0.8]] call _fnc_picture;
                };
                // The row itself (its name is the button's text).
                private _btn = ["ALife_AP_RowButton", [32, _y + 2, ROW_W - 36, ROW_H - 4]] call _fnc_new;
                _btn ctrlSetFontHeight PY(TEXT);
                _btn ctrlSetText _label;
                _btn setVariable ["alife_id", _id];
                _btn ctrlAddEventHandler ["ButtonClick", { ["click", (_this select 0) getVariable ["alife_id", ""]] call ALife_fnc_adminPanel; }];
                // The star.
                private _fav = _id in _favs;
                private _star = ["ALife_RscActivePicture", [10, _y + 8, 16, 16]] call _fnc_new;
                _star ctrlSetText (["ui\admin\star_off_ca.paa", "ui\admin\star_on_ca.paa"] select _fav);
                _star ctrlSetTextColor ([[1, 1, 1, 0.45], [0.984, 0.749, 0.141, 1]] select _fav);
                _star ctrlSetActiveColor ([[1, 1, 1, 0.9], [1, 0.82, 0.3, 1]] select _fav);
                _star ctrlSetTooltip (["Add to favourites", "Remove from favourites"] select _fav);
                _star setVariable ["alife_id", _id];
                _star ctrlAddEventHandler ["ButtonClick", { ["fav", (_this select 0) getVariable ["alife_id", ""]] call ALife_fnc_adminPanel; }];

                // Open: each input (a label, then a white field), then Confirm.
                if (_isOpen) then {
                    private _yy = _y + ROW_H + 2;
                    {
                        private _name = _x;
                        (_inputDefs get _name) params ["_inLabel", "_kind"];
                        private _l = ["ALife_AP_Text", [12, _yy, FIELD_W, LABEL_H]] call _fnc_new;
                        _l ctrlSetFontHeight PY(14);
                        _l ctrlSetTextColor [1, 1, 1, 0.75];
                        _l ctrlSetText _inLabel;
                        _yy = _yy + LABEL_H;
                        private _fh = [FIELD_H, CODE_H] select (_kind == "code");
                        ["field", [12, _yy, FIELD_W, _fh], [1, 1, 1, 1]] call _fnc_picture;
                        private _c = controlNull;
                        if (_kind == "combo") then {
                            _c = ["ALife_AP_Combo", [18, _yy, FIELD_W - 12, _fh]] call _fnc_new;
                            (_name call _fnc_choices) params ["_choices", "_default"];
                            private _want = _values getOrDefault [_name, _default];
                            private _sel = 0;
                            {
                                private _i = _c lbAdd (_x select 0);
                                _c lbSetData [_i, _x select 1];
                                if ((_x select 1) == _want) then { _sel = _i; };
                            } forEach _choices;
                            _c lbSetCurSel _sel;
                        } else {
                            _c = [["ALife_AP_Edit", "ALife_AP_Code"] select (_kind == "code"), [16, _yy, FIELD_W - 8, _fh]] call _fnc_new;
                            _c ctrlSetText (_values getOrDefault [_name, ["", "1"] select (_name == "amount")]);
                        };
                        _c ctrlSetFontHeight PY(15);
                        ALife_apInputs set [_name, _c];
                        _yy = _yy + _fh + 6;
                    } forEach _inputs;
                    private _danger = _id in ["kick", "ban", "banId"];
                    private _by = _yy + 4;
                    ["button", [ROW_W - 12 - BUTTON_W, _by, BUTTON_W, FIELD_H], [[1, 1, 1, 1], [0.86, 0.26, 0.26, 1]] select _danger] call _fnc_picture;
                    private _go = ["ALife_AP_Button", [ROW_W - 12 - BUTTON_W, _by, BUTTON_W, FIELD_H]] call _fnc_new;
                    _go ctrlSetFontHeight PY(15);
                    _go ctrlSetText (["Confirm", _label] select _danger);
                    if (_danger) then { _go ctrlSetTextColor [1, 1, 1, 1]; };
                    _go setVariable ["alife_id", _id];
                    _go ctrlAddEventHandler ["ButtonClick", { ["run", (_this select 0) getVariable ["alife_id", ""]] call ALife_fnc_adminPanel; }];
                };
                _y = _y + _rowH + ROW_GAP;
            } forEach _list;
            _y = _y + 6;
        } forEach _sections;
        if ((_scroll select 0) >= 0) then { _group ctrlSetScrollValues _scroll; };
    };

    case "click": {
        private _i = _rows findIf { (_x select 0) == _arg };
        if (_i < 0) exitWith {};
        (_rows select _i) params ["_id", "", "_perm", "", "_inputs"];
        if !(_perm call _can) exitWith {};
        if (_inputs isNotEqualTo []) exitWith {
            ALife_apOpen = ["", _id] select ((missionNamespace getVariable ["ALife_apOpen", ""]) != _id);
            ["build"] call ALife_fnc_adminPanel;
        };
        ["run", _id] call ALife_fnc_adminPanel;
    };

    case "fav": {
        private _favs = +(profileNamespace getVariable ["ALife_adminFavs", []]);
        if (_arg in _favs) then { _favs = _favs - [_arg]; } else { _favs pushBack _arg; };
        profileNamespace setVariable ["ALife_adminFavs", _favs];
        saveProfileNamespace;
        ["build"] call ALife_fnc_adminPanel;
    };

    case "run": {
        if (isNull _display) exitWith {};
        private _i = _rows findIf { (_x select 0) == _arg };
        if (_i < 0) exitWith {};
        (_rows select _i) params ["_id", "_label", "_perm", "", "_inputs"];
        if !(_perm call _can) exitWith {};
        call _fnc_save;
        private _values = ALife_apValues;
        private _get = { _values getOrDefault [_this, ""] };

        // Check what's needed.
        private _t = objNull;
        private _err = "";
        if ("target" in _inputs) then {
            private _uid = "target" call _get;
            private _p = allPlayers findIf { getPlayerUID _x == _uid };
            if (_uid != "" && { _p >= 0 }) then { _t = allPlayers select _p; } else { _err = "Select a target first."; };
        };
        if ("amount" in _inputs && { floor parseNumber ("amount" call _get) < 1 }) then { _err = "Enter an amount (1 or more)."; };
        {
            if (_x in _inputs && { ((_x call _get) splitString " ") isEqualTo [] }) then {
                _err = switch (_x) do { case "message": { "Type the message first." }; case "reason": { "Type a reason first." }; case "uid": { "Type their Steam64 ID first." }; default { "Type the code first." }; };
            };
        } forEach ["code", "uid", "message", "reason"];
        if ("dept" in _inputs && { ("dept" call _get) == "" }) then { _err = "You can't whitelist for either department."; };
        if (_err != "") exitWith { [_err, "warning"] call ALife_fnc_toast; };

        // Delete Vehicle / Self Disconnect: a second click within 4 s.
        if (_id in ["deleteVeh", "disconnect"]) then {
            private _pending = missionNamespace getVariable ["ALife_adminConfirm", []];
            if ((_pending param [0, ""]) == _id && { diag_tickTime - (_pending param [1, 0]) < 4 }) then {
                ALife_adminConfirm = [];
            } else {
                ALife_adminConfirm = [_id, diag_tickTime];
                _id = "";
                [format ["Click %1 again to confirm.", _label], "warning"] call ALife_fnc_toast;
            };
        };
        if (_id == "") exitWith {};

        private _reason = ["reason" call _get, "message" call _get] select ("message" in _inputs);
        private _amount = floor parseNumber ("amount" call _get);
        private _args = switch (_id) do {
            case "ban": { [_reason, parseNumber ("ban" call _get)] };
            case "banId": { [_reason, parseNumber ("ban" call _get), (("uid" call _get) splitString " ") joinString ""] };
            case "compensate": { [_reason, _amount, "account" call _get] };
            case "give": { ["item" call _get, _amount] };
            case "giveLicence": { ["licence" call _get] };
            case "giveCash": { ["", _amount] };
            case "giveCar": { ["car" call _get, "deliver" call _get] };
            case "weather": { ["weather" call _get] };
            case "spawnVehicle": { ["vehicle" call _get] };
            case "whitelist": { ["dept" call _get, parseNumber ("level" call _get)] };
            case "time": { [parseNumber ("hour" call _get)] };
            case "console": { ["code" call _get, "where" call _get] };
            default { [_reason] };
        };
        // The text typed for it is used up.
        { _values deleteAt _x; } forEach (["message", "reason", "uid"] select { _x in _inputs });

        switch (true) do {
            case (_id == "selfRevive"): { ["exec", ["heal", player, []]] call ALife_fnc_admin; };
            case (_id == "console" && { ("where" call _get) == "local" }): {
                // Logged by the server first, then run here.
                [player, "console", objNull, _args] remoteExecCall ["ALife_fnc_adminAction", 2];
                private _result = call compile ("code" call _get);
                private _text = if (isNil "_result") then { "nothing" } else { str _result };
                [format ["Local: %1", ((_text select [0, 300]) splitString "<>&") joinString ""], "info"] call ALife_fnc_toast;
            };
            default { ["exec", [_id, _t, _args]] call ALife_fnc_admin; };
        };
        // Lay out again (toggles show ON; the server's changes land first).
        [] spawn {
            uiSleep 0.3;
            ["build"] call ALife_fnc_adminPanel;
        };
    };
};
