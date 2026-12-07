/*
    ALife_fnc_admin (client)

    The player window (ui\admin.hpp), opened from the admin panel's Players
    row (ALife_fnc_adminPanel: Left Shift + F1 -- CfgALife >> adminKey --
    or the phone's Admin app; also on the death and spawn screens, where it
    opens on top of them). It looks like the panel and is laid out in 1080p
    pixels the same way. What a staff member can do comes from their
    website permissions (loaded with their character: ALife_phone "perms")
    -- server owners (CfgALife >> owners[]) get everything: only those
    buttons are shown, and the server checks every action again
    (ALife_fnc_adminAction), which also logs the important ones to the
    staff log / #staff-log. The plan: docs/ADMIN_MENU.md.

    Left: every player, searchable by name or Steam UID and filtered by
    faction or staff; staff first; flags for downed / restrained / frozen /
    in the spawn menu. Double-click one to spectate them.

    Right: who the selected player is (live: health, grid, distance, state;
    from the server: cash, bank, bounty, jail, gang, rank, licences), then
    the actions in groups:
        Moderate: Message (game.admin), Warn (game.warn), Freeze / unfreeze
            (game.freeze), Kick (game.kick), Ban (bans.issue; Permanent
            needs bans.permanent)
        Move: Go to, Bring here (game.teleport), Spectate (game.spectate),
            Eject from vehicle (game.teleport)
        Care & economy: Heal / revive (game.heal), Give cash, Give item,
            Give / take licence (game.spawn), Compensate (players.compensate;
            over $10,000 needs players.compensate_large)
        More: Give arsenal (game.spawn), Their vehicles (game.vehicles)
    An action that needs something (a reason, an amount, a ban length...)
    opens a box at the bottom with only those inputs and a confirm button;
    the rest run straight away. Self / world tools are in the admin panel.

    Modes:
        ["open"] / ["onLoad", display] / ["refresh"] / ["select"]
        ["hotkey"]       - Left Shift + F1: close this window if it's open,
                           otherwise open / close the admin panel
        ["action", index] - a button (index in _buttons)
        ["confirm"] / ["cancel"] - the inputs box
        ["dblclick"]     - the player list: spectate
        ["licences", [uid, faction, licences, info]] - from the server
        ["staff", [uids]] - from the server: the staff online
        ["exec", [id, target, args]] - do an action whose inputs are checked
                           (this window and the admin panel); the server
                           checks the permission again

    The display is kept in uiNamespace: findDisplay doesn't find a dialog
    until its onLoad has finished.
*/

#define IDD 5800
#define IDC_TITLE 5801
#define IDC_COUNT 5802
#define IDC_DETAILS 5803
#define IDC_STATS 5804
#define IDC_CLOSE 5805
#define IDC_FILL 5806
#define IDC_LINE 5807
#define IDC_LIST 5810
#define IDC_SEARCH 5811
#define IDC_FILTER 5812
#define IDC_SEARCHFIELD 5813
#define IDC_SEARCHICON 5814
#define IDC_SEARCHHINT 5815
#define IDC_FILTERFIELD 5816
#define IDC_LISTLINE 5817
#define IDC_CARD 5818
#define IDC_REASON 5820
#define IDC_AMOUNT 5821
#define IDC_ACCOUNT 5822
#define IDC_BAN 5823
#define IDC_ITEM 5824
#define IDC_LICENCE 5826
#define IDC_FORMLABEL 5827
#define IDC_CONFIRM 5828
#define IDC_CANCEL 5829
#define IDC_FORMBACK 5830
#define IDC_CONFIRMFILL 5831
#define IDC_CANCELLINE 5832
#define IDC_FIELD 5840
#define IDC_BUTTON 5850

// Sizes, in 1080p pixels (tools/phone_icons/make_admin.py draws for these).
#define WIN_W 1240
#define WIN_H 760
#define LEFT_W 340
#define RIGHT_X 388
#define RIGHT_W 828
#define CARD_H 200
#define CHIP_W 158
#define CHIP_H 32
#define CHIP_GAP 9.5
#define FORM_H 96
#define FIELD_H 28
#define PX(n) ((n) * _k * pixelW)
#define PY(n) ((n) * _k * pixelH)

params ["_mode", ["_arg", ""]];

private _display = uiNamespace getVariable ["ALife_adminDisplay", displayNull];
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _perms = _data getOrDefault ["perms", []];
private _owner = (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners");
private _can = { _owner || { _this in _perms } };
private _safe = { (_this splitString "<>&") joinString "" };
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };
private _k = safezoneH / pixelH / 1080;
// Structured text: a <t size> for a height in pixels (the controls' size is 0.025).
private _sz = { str (PY(_this) / 0.025) };
// The window's top left, centred on the screen.
private _x0 = safezoneX + (safezoneW - PX(WIN_W)) / 2;
private _y0 = safezoneY + (safezoneH - PY(WIN_H)) / 2;
private _fnc_place = {
    params ["_c", "_cx", "_cy", "_cw", "_ch"];
    _c ctrlSetPosition [_x0 + PX(_cx), _y0 + PY(_cy), PX(_cw), PY(_ch)];
    _c ctrlCommit 0;
};

// [id, label, permission, group, inputs]. Inputs, in the box at the bottom:
// "message" / "reason" (text, needed), "note" (text, optional), "amount",
// "account", "ban", "item", "licence".
private _buttons = [
    ["message", "Message", "game.admin", "Moderate", ["message"]],
    ["warn", "Warn", "game.warn", "Moderate", ["reason"]],
    ["freeze", "Freeze / unfreeze", "game.freeze", "Moderate", []],
    ["kick", "Kick", "game.kick", "Moderate", ["reason"]],
    ["ban", "Ban", "bans.issue", "Moderate", ["reason", "ban"]],
    ["goto", "Go to", "game.teleport", "Move", []],
    ["bring", "Bring here", "game.teleport", "Move", []],
    ["spectate", "Spectate", "game.spectate", "Move", []],
    ["eject", "Eject from vehicle", "game.teleport", "Move", []],
    ["heal", "Heal / revive", "game.heal", "Care & economy", []],
    ["giveCash", "Give cash", "game.spawn", "Care & economy", ["amount", "note"]],
    ["compensate", "Compensate", "players.compensate", "Care & economy", ["reason", "amount", "account"]],
    ["give", "Give item", "game.spawn", "Care & economy", ["item", "amount"]],
    ["giveLicence", "Give / take licence", "game.spawn", "Care & economy", ["licence"]],
    ["giveArsenal", "Give arsenal", "game.spawn", "More", []],
    ["vehicles", "Their vehicles", "game.vehicles", "More", []]
];
private _inputIdc = createHashMapFromArray [["message", IDC_REASON], ["reason", IDC_REASON], ["note", IDC_REASON], ["amount", IDC_AMOUNT],
    ["account", IDC_ACCOUNT], ["ban", IDC_BAN], ["item", IDC_ITEM], ["licence", IDC_LICENCE]];
private _formIdcs = [IDC_FORMBACK, IDC_FORMLABEL, IDC_REASON, IDC_AMOUNT, IDC_ACCOUNT, IDC_BAN, IDC_ITEM, IDC_LICENCE,
    IDC_CONFIRM, IDC_CANCEL, IDC_CONFIRMFILL, IDC_CANCELLINE, IDC_FIELD, IDC_FIELD + 1, IDC_FIELD + 2, IDC_FIELD + 3];

// The selected player (by UID, so the list can refresh underneath).
private _fnc_target = {
    private _uid = missionNamespace getVariable ["ALife_adminTarget", ""];
    private _i = allPlayers findIf { getPlayerUID _x == _uid };
    if (_i < 0) then { objNull } else { allPlayers select _i }
};
private _fnc_faction = {
    if (isObjectHidden _this && { _this != player }) exitWith { "" };
    [side group _this] call ALife_fnc_sideToFaction
};
// Hide the inputs box (and forget the pending action).
private _fnc_closeForm = {
    ALife_adminPending = -1;
    { (_display displayCtrl _x) ctrlShow false; } forEach _formIdcs;
};

switch (_mode) do {
    case "open": {
        if !("game.admin" call _can) exitWith { ["You're not on the staff team.", "warning"] call ALife_fnc_toast; };
        // The death / spawn screens stay underneath; anything else is closed.
        if (dialog && { isNull (findDisplay 4900) } && { isNull (findDisplay 4800) }) then { closeDialog 0; };
        createDialog "ALife_Admin";
    };

    case "hotkey": {
        if !("game.admin" call _can) exitWith { false }; // not staff: the key does nothing
        if (!isNull _display) exitWith { _display closeDisplay 2; true };
        ["hotkey"] call ALife_fnc_adminPanel
    };

    case "onLoad": {
        _display = _arg;
        uiNamespace setVariable ["ALife_adminDisplay", _display];
        ALife_adminOpen = true;
        ALife_adminPending = -1;
        // Shift + F1 again closes it (this screen takes the keyboard).
        _display displayAddEventHandler ["KeyDown", {
            params ["_d", "_key", "_shift", "_ctrl", "_alt"];
            if (_shift && { !_ctrl } && { !_alt } && { _key == getNumber (missionConfigFile >> "CfgALife" >> "adminKey") }) exitWith { _d closeDisplay 2; true };
            false
        }];
        ALife_adminInfo = [];
        ALife_adminInfoAsked = [[], 0];

        // Lay it out.
        {
            _x params ["_idc", "_cx", "_cy", "_cw", "_ch"];
            [_display displayCtrl _idc, _cx, _cy, _cw, _ch] call _fnc_place;
        } forEach [
            [IDC_FILL, 0, 0, WIN_W, WIN_H],
            [IDC_LINE, 0, 0, WIN_W, WIN_H],
            [IDC_TITLE, 24, 14, 500, 36],
            [IDC_STATS, 620, 21, WIN_W - 24 - 34 - 620, 28],
            [IDC_CLOSE, WIN_W - 24 - 18, 24, 18, 18],
            [IDC_SEARCHFIELD, 24, 64, LEFT_W, 32],
            [IDC_SEARCH, 32, 66, LEFT_W - 44, 28],
            [IDC_SEARCHHINT, 36, 66, LEFT_W - 48, 28],
            [IDC_SEARCHICON, 24 + LEFT_W - 28, 72, 16, 16],
            [IDC_FILTERFIELD, 24, 104, LEFT_W, FIELD_H],
            [IDC_FILTER, 30, 104, LEFT_W - 12, FIELD_H],
            [IDC_COUNT, 26, 138, LEFT_W, 24],
            [IDC_LISTLINE, 24, 164, LEFT_W, WIN_H - 164 - 24],
            [IDC_LIST, 30, 170, LEFT_W - 12, WIN_H - 164 - 36],
            [IDC_CARD, RIGHT_X, 64, RIGHT_W, CARD_H],
            [IDC_DETAILS, RIGHT_X + 16, 76, RIGHT_W - 32, CARD_H - 24],
            [IDC_FORMBACK, RIGHT_X, WIN_H - 24 - FORM_H, RIGHT_W, FORM_H],
            [IDC_FORMLABEL, RIGHT_X + 14, WIN_H - 24 - FORM_H + 10, RIGHT_W - 28, 26]
        ];
        (_display displayCtrl IDC_TITLE) ctrlSetFontHeight PY(26);
        { (_display displayCtrl _x) ctrlSetFontHeight PY(17); } forEach [IDC_SEARCH, IDC_SEARCHHINT];
        (_display displayCtrl IDC_COUNT) ctrlSetFontHeight PY(14);
        { (_display displayCtrl _x) ctrlSetFontHeight PY(15); } forEach [IDC_FILTER, IDC_REASON, IDC_AMOUNT, IDC_ACCOUNT, IDC_BAN, IDC_ITEM, IDC_LICENCE, IDC_CONFIRM, IDC_CANCEL];
        private _rank = _data getOrDefault ["staffRank", ""];
        if (_rank != "") then {
            (_display displayCtrl IDC_TITLE) ctrlSetText format ["Players  ·  %1", ((_rank splitString "_") apply { (toUpper (_x select [0, 1])) + (_x select [1]) }) joinString " "];
        };

        // The player list's search and filter.
        (_display displayCtrl IDC_SEARCH) ctrlAddEventHandler ["KeyUp", {
            params ["_edit"];
            ((ctrlParent _edit) displayCtrl 5815) ctrlShow (ctrlText _edit == ""); // the hint
            ["refresh"] call ALife_fnc_admin;
        }];
        private _combo = _display displayCtrl IDC_FILTER;
        { _combo lbSetData [_combo lbAdd (_x select 1), _x select 0]; } forEach [["", "Everyone"], ["civ", "Civilians"], ["cop", "Police"], ["medic", "EMS"], ["staff", "Staff"]];
        _combo lbSetCurSel 0;

        // The inputs.
        _combo = _display displayCtrl IDC_ACCOUNT;
        { _combo lbSetData [_combo lbAdd (_x select 1), _x select 0]; } forEach [["civ", "Civilian bank"], ["cop", "Police bank"], ["medic", "EMS bank"]];
        _combo lbSetCurSel 0;
        _combo = _display displayCtrl IDC_BAN;
        {
            if ((_x select 0) > 0 || { "bans.permanent" call _can }) then { _combo lbSetValue [_combo lbAdd (_x select 1), _x select 0]; };
        } forEach [[60, "1 hour"], [1440, "1 day"], [4320, "3 days"], [10080, "7 days"], [43200, "30 days"], [0, "Permanent"]];
        _combo lbSetCurSel 1;
        _combo = _display displayCtrl IDC_LICENCE;
        { _combo lbSetData [_combo lbAdd getText (_x >> "displayName"), configName _x]; } forEach ("true" configClasses (missionConfigFile >> "CfgLicences"));
        _combo lbSetCurSel 0;
        _combo = _display displayCtrl IDC_ITEM;
        private _items = ("true" configClasses (missionConfigFile >> "CfgItems")) apply { [getText (_x >> "displayName"), configName _x] };
        _items sort true;
        { _combo lbSetData [_combo lbAdd (_x select 0), _x select 1]; } forEach _items;
        _combo lbSetCurSel 0;
        call _fnc_closeForm;

        // The action buttons this staff member can use, in groups (a
        // heading, then five to a row), under the player's details.
        private _y = 64 + CARD_H + 18;
        private _group = "";
        private _n = 0;
        {
            _x params ["_id", "_label", "_perm", "_grp"];
            if (_perm call _can) then {
                if (_grp != _group) then {
                    if (_n > 0) then { _y = _y + CHIP_H + 14; };
                    private _h = _display ctrlCreate ["ALife_AP_Text", -1];
                    [_h, RIGHT_X + 2, _y, RIGHT_W, 22] call _fnc_place;
                    _h ctrlSetFont "PuristaMedium";
                    _h ctrlSetFontHeight PY(14);
                    _h ctrlSetTextColor [0.6, 0.66, 0.78, 1];
                    _h ctrlSetText toUpper _grp;
                    _y = _y + 24;
                    _group = _grp;
                    _n = 0;
                };
                if (_n == 5) then { _n = 0; _y = _y + CHIP_H + 8; };
                private _cx = RIGHT_X + _n * (CHIP_W + CHIP_GAP);
                private _danger = _id in ["kick", "ban"];
                private _pic = _display ctrlCreate ["ALife_AP_Picture", -1];
                [_pic, _cx, _y, CHIP_W, CHIP_H] call _fnc_place;
                _pic ctrlSetText (["ui\admin\chip_line_ca.paa", "ui\admin\chip_fill_ca.paa"] select _danger);
                _pic ctrlSetTextColor ([[1, 1, 1, 0.55], [0.86, 0.26, 0.26, 0.85]] select _danger);
                private _btn = _display ctrlCreate ["ALife_AP_Chip", IDC_BUTTON + _forEachIndex];
                [_btn, _cx + 3, _y + 2, CHIP_W - 6, CHIP_H - 4] call _fnc_place;
                _btn ctrlSetFontHeight PY(16);
                _btn ctrlSetText _label;
                _btn ctrlAddEventHandler ["ButtonClick", { ["action", ctrlIDC (_this select 0) - IDC_BUTTON] call ALife_fnc_admin; }];
                _n = _n + 1;
            };
        } forEach _buttons;

        // Who's staff: asked from the server (it isn't public).
        [player, "staff", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2];
        ["refresh"] call ALife_fnc_admin;
        ctrlSetFocus (_display displayCtrl IDC_SEARCH);
        // Keep the list and the selected player's details fresh while open.
        [] spawn {
            private _n = 0;
            while { missionNamespace getVariable ["ALife_adminOpen", false] } do {
                uiSleep 2;
                _n = _n + 1;
                if (!(missionNamespace getVariable ["ALife_adminOpen", false])) exitWith {};
                if (_n mod 15 == 0) then { [player, "staff", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2]; };
                ["refresh"] call ALife_fnc_admin;
            };
        };
    };

    case "staff": {
        ALife_adminStaff = _arg;
        ["refresh"] call ALife_fnc_admin;
    };

    case "refresh": {
        if (isNull _display) exitWith {};
        (_display displayCtrl IDC_STATS) ctrlSetStructuredText parseText format [
            "<t align='right' size='%4' color='#8b98b3'><t color='#ffffff' font='PuristaMedium'>%1</t> online   ·   server up <t color='#ffffff'>%2h %3m</t></t>",
            count allPlayers, floor (serverTime / 3600), floor ((serverTime mod 3600) / 60), 16 call _sz];
        private _list = _display displayCtrl IDC_LIST;
        private _search = toLower ctrlText (_display displayCtrl IDC_SEARCH);
        private _filter = (_display displayCtrl IDC_FILTER) lbData lbCurSel (_display displayCtrl IDC_FILTER);
        private _staff = missionNamespace getVariable ["ALife_adminStaff", []];
        private _players = allPlayers select {
            private _p = _x;
            (_search == "" || { (toLower (_p getVariable ["alife_name", name _p])) find _search >= 0 } || { (getPlayerUID _p) find _search >= 0 })
            && { switch (_filter) do {
                case "": { true };
                case "staff": { getPlayerUID _p in _staff };
                default { (_p call _fnc_faction) == _filter };
            } }
        };
        // Staff first, then by name.
        _players = [_players, [], { toLower (_x getVariable ["alife_name", name _x]) }] call BIS_fnc_sortBy;
        _players = (_players select { getPlayerUID _x in _staff }) + (_players select { !(getPlayerUID _x in _staff) });
        private _selected = missionNamespace getVariable ["ALife_adminTarget", ""];
        lnbClear _list;
        {
            private _p = _x;
            private _faction = _p call _fnc_faction;
            private _flags = [];
            if (getPlayerUID _p in _staff) then { _flags pushBack "staff"; };
            if (isObjectHidden _p) then { _flags pushBack "menu"; };
            if (_p getVariable ["alife_downed", false]) then { _flags pushBack "down"; };
            if (_p getVariable ["alife_restrained", false]) then { _flags pushBack "cuffed"; };
            if (_p getVariable ["alife_frozen", false]) then { _flags pushBack "frozen"; };
            private _row = _list lnbAddRow [(_p getVariable ["alife_name", name _p]) call _safe,
                switch (_faction) do { case "cop": { "Police" }; case "medic": { "EMS" }; case "civ": { "Civilian" }; default { "-" }; },
                _flags joinString " "];
            _list lnbSetData [[_row, 0], getPlayerUID _p];
            _list lnbSetColor [[_row, 1], switch (_faction) do { case "cop": { [0.34, 0.62, 1, 1] }; case "medic": { [0.29, 0.81, 0.59, 1] }; default { [0.7, 0.55, 0.9, 1] }; }];
            _list lnbSetColor [[_row, 2], [[0.545, 0.596, 0.702, 1], [0.988, 0.647, 0.647, 1]] select (_p getVariable ["alife_downed", false] || { _p getVariable ["alife_frozen", false] })];
            if ("staff" in _flags) then { _list lnbSetColor [[_row, 0], [0.984, 0.749, 0.141, 1]]; };
            if (getPlayerUID _p == _selected) then { _list lnbSetCurSelRow _row; };
        } forEach _players;
        (_display displayCtrl IDC_COUNT) ctrlSetText format ["PLAYERS (%1%2)", count _players, ["", format [" OF %1", count allPlayers]] select (count _players != count allPlayers)];
        ["select", true] call ALife_fnc_admin;
    };

    // From the server: [uid, faction, licences, [[key, value], ...]] for
    // the selected player (cash, bank, bounty, jail, gang, rank).
    case "licences": {
        ALife_adminInfo = _arg;
        ["select", true] call ALife_fnc_admin;
    };

    case "dblclick": {
        private _i = _buttons findIf { (_x select 0) == "spectate" };
        if (_i >= 0 && { "game.spectate" call _can }) then { ["select"] call ALife_fnc_admin; ["action", _i] call ALife_fnc_admin; };
    };

    case "select": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        if (_row >= 0 && { _arg isNotEqualTo true }) then { ALife_adminTarget = _list lnbData [_row, 0]; };
        private _t = call _fnc_target;
        // What the server knows (money, licences...): asked for when the
        // selected player or their faction changes, and every 10 s.
        private _info = [];
        if (!isNull _t) then {
            private _key = [getPlayerUID _t, _t getVariable ["alife_faction", ""]];
            private _known = missionNamespace getVariable ["ALife_adminInfo", []];
            if ((_known select [0, 2]) isEqualTo _key) then { _info = _known; };
            (missionNamespace getVariable ["ALife_adminInfoAsked", [[], 0]]) params ["_askedKey", "_askedAt"];
            if (_askedKey isNotEqualTo _key || { diag_tickTime - _askedAt > 10 }) then {
                ALife_adminInfoAsked = [_key, diag_tickTime];
                [player, "licences", _t, []] remoteExecCall ["ALife_fnc_adminAction", 2];
            };
        };
        private _s16 = 16 call _sz;
        (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText (if (isNull _t) then {
            format ["<t size='%1' color='#8b98b3'>Pick a player on the left (search by name or Steam UID).<br/>Double-click one to spectate.</t>", 17 call _sz]
        } else {
            private _faction = _t call _fnc_faction;
            private _state = [];
            if (_t getVariable ["alife_downed", false]) then { _state pushBack "<t color='#fca5a5'>downed</t>"; };
            if (!alive _t && { !(_t getVariable ["alife_downed", false]) }) then { _state pushBack "dead"; };
            if (_t getVariable ["alife_restrained", false]) then { _state pushBack "<t color='#fbbf24'>restrained</t>"; };
            if (_t getVariable ["alife_frozen", false]) then { _state pushBack "<t color='#93c5fd'>frozen</t>"; };
            if (isObjectHidden _t) then { _state pushBack "in the spawn menu"; };
            if (vehicle _t != _t) then { _state pushBack format ["in a %1", getText (configFile >> "CfgVehicles" >> typeOf vehicle _t >> "displayName")]; };
            private _get = { ((_info param [3, []]) select { (_x select 0) == _this }) param [0, ["", ""]] select 1 };
            private _money = if (_info isEqualTo []) then { "<t color='#8b98b3'>Loading...</t>" } else {
                private _bits = [
                    format ["<t color='#8b98b3'>Cash </t>%1", ("cash" call _get) call _fnc_money],
                    format ["<t color='#8b98b3'>Bank </t>%1", ("bank" call _get) call _fnc_money]
                ];
                if (("bounty" call _get) isEqualType 0 && { ("bounty" call _get) > 0 }) then { _bits pushBack format ["<t color='#fca5a5'>Bounty %1</t>", ("bounty" call _get) call _fnc_money]; };
                if (("jail" call _get) isEqualType 0 && { ("jail" call _get) > 0 }) then { _bits pushBack format ["<t color='#fbbf24'>In jail %1 min</t>", ceil (("jail" call _get) / 60)]; };
                private _names = (_info param [2, []]) apply { getText (missionConfigFile >> "CfgLicences" >> _x >> "displayName") };
                (_bits joinString "      ") + format ["<br/><t color='#8b98b3'>Licences </t>%1", if (_names isEqualTo []) then { "none" } else { _names joinString ", " }]
            };
            private _tags = [];
            switch (_faction) do { case "cop": { _tags pushBack "<t color='#57a0ff'>Police</t>"; }; case "medic": { _tags pushBack "<t color='#4acf97'>EMS</t>"; }; case "civ": { _tags pushBack "<t color='#b38ce6'>Civilian</t>"; }; };
            if (_info isNotEqualTo []) then {
                if (("rank" call _get) isEqualType "" && { ("rank" call _get) != "" }) then { _tags pushBack (("rank" call _get) call _safe); };
                if (("gang" call _get) isEqualType "" && { ("gang" call _get) != "" }) then { _tags pushBack format ["[%1] %2", ("gang" call _get) call _safe, ("gangName" call _get) call _safe]; };
            };
            if (getPlayerUID _t in (missionNamespace getVariable ["ALife_adminStaff", []])) then { _tags pushBack "<t color='#fbbf24'>Staff</t>"; };
            format ["<t size='%9' font='PuristaMedium'>%1</t><t size='%10'>     %2</t><br/><t size='%10'><t color='#8b98b3'>UID </t>%3     <t color='#8b98b3'>Health </t>%4%%     <t color='#8b98b3'>Grid </t>%5     <t color='#8b98b3'>Distance </t>%6 m%7<br/>%8</t>",
                (_t getVariable ["alife_name", name _t]) call _safe, _tags joinString "  ·  ", getPlayerUID _t, round ((1 - damage _t) * 100),
                mapGridPosition _t, round (player distance _t),
                if (_state isEqualTo []) then { "" } else { "<br/>" + (_state joinString ", ") }, _money, 26 call _sz, _s16]
        });
        // The inputs box names who it's for.
        private _pending = missionNamespace getVariable ["ALife_adminPending", -1];
        if (_pending >= 0) then {
            (_buttons select _pending) params ["", "_label"];
            (_display displayCtrl IDC_FORMLABEL) ctrlSetStructuredText parseText format ["<t size='%3'><t font='PuristaMedium'>%1</t>%2</t>",
                _label, if (isNull _t) then { "<t color='#fca5a5'>  - pick a player</t>" } else { "<t color='#8b98b3'>  ·  </t>" + ((_t getVariable ["alife_name", name _t]) call _safe) }, _s16];
        };
    };

    case "cancel": { if (!isNull _display) then { call _fnc_closeForm; }; };

    // A button: run it, or open the inputs box for what it needs.
    case "action": {
        if (isNull _display) exitWith {};
        (_buttons param [_arg, []]) params [["_id", ""], ["_label", ""], ["_perm", ""], "", ["_inputs", []]];
        if (_id == "" || { !(_perm call _can) }) exitWith {};
        if (isNull call _fnc_target) exitWith { ["Pick a player first.", "warning"] call ALife_fnc_toast; };
        if (_inputs isEqualTo []) exitWith {
            call _fnc_closeForm;
            ["run", _arg] call ALife_fnc_admin;
        };
        // Lay the inputs out left to right on white fields (the dialog's
        // own FieldBack pictures, behind them): text fills what's left;
        // Confirm and Cancel on the right.
        call _fnc_closeForm;
        ALife_adminPending = _arg;
        private _fy = WIN_H - 24 - FORM_H + 52;
        private _cancelX = RIGHT_X + RIGHT_W - 14 - 100;
        private _confirmX = _cancelX - 8 - 150;
        private _widths = createHashMapFromArray [["amount", 110], ["account", 150], ["ban", 130], ["item", 220], ["licence", 220]];
        private _fixed = 0;
        { _fixed = _fixed + (_widths getOrDefault [_x, 0]) + 8; } forEach _inputs;
        private _textW = (_confirmX - 12 - (RIGHT_X + 14) - _fixed) max 160;
        private _fx = RIGHT_X + 14;
        {
            private _c = _display displayCtrl (_inputIdc get _x);
            private _w = _widths getOrDefault [_x, _textW];
            private _field = _display displayCtrl (IDC_FIELD + _forEachIndex);
            [_field, _fx, _fy, _w, FIELD_H] call _fnc_place;
            _field ctrlShow true;
            private _combo = ctrlType _c == 4;
            [_c, _fx + ([4, 6] select _combo), _fy, _w - ([8, 12] select _combo), FIELD_H] call _fnc_place;
            _c ctrlShow true;
            _c ctrlSetTooltip (switch (_x) do {
                case "message": { "The message" };
                case "reason": { "The reason (they see it, and it's logged)" };
                case "note": { "A note for the log (optional)" };
                case "amount": { "Amount" };
                default { "" };
            });
            _fx = _fx + _w + 8;
        } forEach _inputs;
        if (("amount" in _inputs) && { ctrlText (_display displayCtrl IDC_AMOUNT) == "" }) then { (_display displayCtrl IDC_AMOUNT) ctrlSetText "1"; };
        private _danger = _id in ["kick", "ban"];
        [_display displayCtrl IDC_CONFIRMFILL, _confirmX, _fy, 150, FIELD_H] call _fnc_place;
        [_display displayCtrl IDC_CONFIRM, _confirmX, _fy, 150, FIELD_H] call _fnc_place;
        [_display displayCtrl IDC_CANCELLINE, _cancelX, _fy, 100, FIELD_H] call _fnc_place;
        [_display displayCtrl IDC_CANCEL, _cancelX, _fy, 100, FIELD_H] call _fnc_place;
        (_display displayCtrl IDC_CONFIRMFILL) ctrlSetTextColor ([[1, 1, 1, 1], [0.86, 0.26, 0.26, 1]] select _danger);
        (_display displayCtrl IDC_CONFIRM) ctrlSetText _label;
        (_display displayCtrl IDC_CONFIRM) ctrlSetTextColor ([[0.051, 0.082, 0.157, 1], [1, 1, 1, 1]] select _danger);
        { (_display displayCtrl _x) ctrlShow true; } forEach [IDC_FORMBACK, IDC_FORMLABEL, IDC_CONFIRM, IDC_CANCEL, IDC_CONFIRMFILL, IDC_CANCELLINE];
        ["select", true] call ALife_fnc_admin;
        if ((_inputs select 0) in ["message", "reason", "note", "amount"]) then { ctrlSetFocus (_display displayCtrl (_inputIdc get (_inputs select 0))); };
    };

    case "confirm": {
        if (isNull _display) exitWith {};
        private _i = missionNamespace getVariable ["ALife_adminPending", -1];
        if (_i < 0) exitWith {};
        ["run", _i] call ALife_fnc_admin;
    };

    // Check the inputs, then do it (the server checks it again).
    case "run": {
        if (isNull _display) exitWith {};
        (_buttons param [_arg, []]) params [["_id", ""], ["_label", ""], ["_perm", ""], "", ["_inputs", []]];
        if (_id == "" || { !(_perm call _can) }) exitWith {};
        private _t = call _fnc_target;
        private _reason = ctrlText (_display displayCtrl IDC_REASON);
        private _amount = floor parseNumber ctrlText (_display displayCtrl IDC_AMOUNT);
        if (isNull _t) exitWith { ["Pick a player first.", "warning"] call ALife_fnc_toast; };
        if (("reason" in _inputs || { "message" in _inputs }) && { (_reason splitString " ") isEqualTo [] }) exitWith {
            [["Type a reason first.", "Type the message first."] select ("message" in _inputs), "warning"] call ALife_fnc_toast;
        };
        if ("amount" in _inputs && { _amount < 1 }) exitWith { ["Enter an amount (1 or more).", "warning"] call ALife_fnc_toast; };
        private _args = switch (_id) do {
            case "ban": { [_reason, (_display displayCtrl IDC_BAN) lbValue lbCurSel (_display displayCtrl IDC_BAN)] };
            case "compensate": { [_reason, _amount, (_display displayCtrl IDC_ACCOUNT) lbData lbCurSel (_display displayCtrl IDC_ACCOUNT)] };
            case "give": { [(_display displayCtrl IDC_ITEM) lbData lbCurSel (_display displayCtrl IDC_ITEM), _amount] };
            case "giveLicence": { [(_display displayCtrl IDC_LICENCE) lbData lbCurSel (_display displayCtrl IDC_LICENCE)] };
            case "giveCash": { [_reason, _amount] };
            default { [_reason] };
        };
        if (_inputs isNotEqualTo []) then {
            call _fnc_closeForm;
            (_display displayCtrl IDC_REASON) ctrlSetText "";
        };
        ["exec", [_id, _t, _args]] call ALife_fnc_admin;
    };

    case "exec": {
        _arg params [["_id", "", [""]], ["_t", objNull, [objNull]], ["_args", [], [[]]]];
        private _vehicle = if (vehicle player != player) then { vehicle player } else { cursorObject };
        if (_id in ["repair", "refuel", "deleteVeh", "unflip"] && { isNull _vehicle || { !(_vehicle isKindOf "LandVehicle" || { _vehicle isKindOf "Air" } || { _vehicle isKindOf "Ship" }) } }) exitWith {
            ["Look at a vehicle (or sit in one) first.", "warning"] call ALife_fnc_toast;
        };
        switch (_id) do {
            // Things only this machine needs to do.
            case "goto": {
                if (vehicle _t != _t && { (vehicle _t) emptyPositions "cargo" > 0 }) then { player moveInCargo vehicle _t; } else { player setPosATL (_t modelToWorld [0, -2, 0]); };
                [format ["Teleported to %1.", name _t], "success"] call ALife_fnc_toast;
            };
            case "spectate": {
                closeDialog 0;
                _t switchCamera "EXTERNAL";
                ALife_adminSpectating = true;
                [format ["Spectating %1. Admin panel -> Stop Spectating to come back.", name _t], "info"] call ALife_fnc_toast;
            };
            case "stopSpectate": {
                player switchCamera "INTERNAL";
                ALife_adminSpectating = false;
            };
            case "vehicles": {
                closeDialog 0;
                ["openAdmin", [getPlayerUID _t, _t getVariable ["alife_name", name _t]]] call ALife_fnc_garageMenu;
            };
            case "healSelf": { player setDamage 0; ["Healed.", "success"] call ALife_fnc_toast; };
            case "arsenal": {
                closeDialog 0;
                [player, "arsenal", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2]; // logged
                ["Open", true] spawn BIS_fnc_arsenal; // the full arsenal; what you leave with is saved with your gear
            };
            case "god": {
                ALife_adminGod = !(missionNamespace getVariable ["ALife_adminGod", false]);
                player allowDamage !ALife_adminGod;
                if (ALife_adminGod) then { [player, "god", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2]; };
                [format ["God mode %1.", ["off", "on"] select ALife_adminGod], "info"] call ALife_fnc_toast;
            };
            case "markers": {
                ALife_adminMarkers = !(missionNamespace getVariable ["ALife_adminMarkers", false]);
                if (ALife_adminMarkers) then {
                    [] spawn {
                        private _shown = [];
                        while { missionNamespace getVariable ["ALife_adminMarkers", false] } do {
                            private _now = [];
                            {
                                private _name = "alife_admin_" + getPlayerUID _x;
                                if (getMarkerType _name == "") then {
                                    createMarkerLocal [_name, getPosWorld _x];
                                    _name setMarkerTypeLocal "mil_dot";
                                };
                                _name setMarkerPosLocal getPosWorld (vehicle _x);
                                _name setMarkerColorLocal (switch ([side group _x] call ALife_fnc_sideToFaction) do { case "cop": { "ColorBLUFOR" }; case "medic": { "ColorGUER" }; default { "ColorCIV" }; });
                                _name setMarkerTextLocal (name _x);
                                _now pushBack _name;
                            } forEach (allPlayers select { _x != player && { alive _x } });
                            { deleteMarkerLocal _x; } forEach (_shown - _now);
                            _shown = _now;
                            uiSleep 1;
                        };
                        { deleteMarkerLocal _x; } forEach _shown;
                    };
                };
                [format ["Player markers %1.", ["off", "on"] select ALife_adminMarkers], "info"] call ALife_fnc_toast;
            };
            case "mapTeleport": {
                closeDialog 0;
                openMap true;
                ["Click on the map to teleport there.", "info"] call ALife_fnc_toast;
                addMissionEventHandler ["MapSingleClick", {
                    params ["", "_pos"];
                    removeMissionEventHandler ["MapSingleClick", _thisEventHandler];
                    (vehicle player) setPosATL [_pos select 0, _pos select 1, 0];
                    openMap false;
                }];
            };
            case "freecam": {
                closeDialog 0;
                [player, "freecam", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2]; // logged
                [] spawn BIS_fnc_camera;
            };
            case "disconnect": {
                closeDialog 0;
                (findDisplay 46) closeDisplay 0;
            };
            case "players": { ["open"] call ALife_fnc_admin; };
            // Everything else: the server checks and does it.
            default {
                if (_id in ["repair", "refuel", "deleteVeh", "unflip"]) then { _args = [_vehicle]; };
                [player, _id, _t, _args] remoteExecCall ["ALife_fnc_adminAction", 2];
            };
        };
    };
};
