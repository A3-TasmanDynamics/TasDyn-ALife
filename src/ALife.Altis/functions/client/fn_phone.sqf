/*
    ALife_fnc_phone (client)

    The phone (ui\phone.hpp, opened with Y). The home screen has a clock and
    a 3 x 3 grid of app icons; each app arranges the same set of generic
    controls (cards, labels, info text, two lists, an amount box, a message
    box, buttons) for itself. Everything that changes something is a
    request to the server, which answers with fresh phone data
    (ALife_fnc_phoneData) -- that refreshes the open app.

    Apps: Messages, Bank, Inventory, Player ID, Settings, Market (live prices),
    Wanted (police: the wanted list), Perks (skills and the talent tree:
    config\CfgSkills.hpp), Admin (staff); Gang, Keys and Admin are
    "coming soon".

    Modes:
        ["open"]                 - open on the home screen
        ["onLoad", display]
        ["home"]                 - back to the home screen
        ["app", index]           - open an app (tile index)
        ["refresh"]              - redraw the open app with current data
        ["select", idc, row]     - a list row was picked
        ["button", n]            - one of the app's buttons
*/

#define IDD_PHONE    5000
#define IDC_BODY     5001
#define IDC_STATUS   5003
#define IDC_CLOCK    5005
#define IDC_ICON     5110
#define IDC_LABEL    5150
#define IDC_TILE     5170
#define IDC_HEADER   5201
#define IDC_BACK     5202
#define IDC_TITLE    5203
#define IDC_APPICON  5204
#define IDC_INFO     5210
#define IDC_LIST     5211
#define IDC_LIST2    5212
#define IDC_EDIT     5213
#define IDC_MESSAGE  5214
#define IDC_LABEL0   5215
#define IDC_BUTTON   5220
#define IDC_CARD0    5230
#define IDC_COMBO    5240
#define IDC_COMBO2   5241

params ["_mode"];
private _args = _this select [1];
private _display = uiNamespace getVariable ["ALife_phoneDisplay", displayNull];

private _apps = ["messages", "bank", "inventory", "playerid", "perks", "gang", "keys", "admin", "settings", "market", "wanted"];
private _titles = ["Messages", "Bank", "Inventory", "Player ID", "Perks", "Gang", "Keys", "Admin", "Settings", "Market", "Wanted"];
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _faction = _data getOrDefault ["faction", missionNamespace getVariable ["ALife_faction", "civ"]];
private _factionName = switch (_faction) do { case "cop": { "Police" }; case "medic": { "EMS" }; default { "Civilian" }; };
private _appControls = [IDC_HEADER, IDC_BACK, IDC_TITLE, IDC_APPICON, IDC_INFO, IDC_LIST, IDC_LIST2, IDC_EDIT, IDC_MESSAGE]
    + ([0, 1, 2] apply { IDC_LABEL0 + _x })
    + ([0, 1] apply { IDC_CARD0 + _x })
    + [IDC_COMBO, IDC_COMBO2]
    + ([0, 1, 2, 3, 4, 5] apply { IDC_BUTTON + _x });

private _fnc_safe = { (_this splitString "<>&") joinString "" };

// Sharp text: structured text sits on a 1-pixel base (ui\phone.hpp), so
// every <t size> is a whole number of screen pixels. Sizes below are for a
// 1080p screen and scale with the resolution, like the phone itself.
private _k = (safezoneH / pixelH) / 1080;
private _fnc_px = { str ((round (_this * _k)) max 8) };
private _fnc_snapX = { (round (_this / pixelW)) * pixelW };
private _fnc_snapY = { (round (_this / pixelH)) * pixelH };
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };

// Place a control in the app area: top/height (and left/width) are
// fractions of that area.
private _fnc_place = {
    params ["_idc", "_top", "_height", ["_left", 0], ["_width", 1]];
    private _ctrl = _display displayCtrl _idc;
    _ctrl ctrlSetPosition [
        (safezoneX + safezoneW * (0.757 + 0.181 * _left)) call _fnc_snapX,
        (safezoneY + safezoneH * (0.382 + 0.545 * _top)) call _fnc_snapY,
        (safezoneW * 0.181 * _width) call _fnc_snapX,
        (safezoneH * 0.545 * _height) call _fnc_snapY
    ];
    _ctrl ctrlCommit 0;
    _ctrl ctrlShow true;
    _ctrl
};
private _fnc_label = {
    params ["_n", "_text", "_top", ["_left", 0], ["_width", 1]];
    ([IDC_LABEL0 + _n, _top, 0.045, _left, _width] call _fnc_place) ctrlSetText _text;
};
// Buttons: grey, or amber for the app's main action.
private _fnc_button = {
    params ["_n", "_text", "_top", "_height", ["_left", 0], ["_width", 1], ["_primary", false]];
    private _ctrl = [IDC_BUTTON + _n, _top, _height, _left, _width] call _fnc_place;
    _ctrl ctrlSetText _text;
    _ctrl ctrlSetBackgroundColor ([[1, 1, 1, 0.09], [0.96, 0.62, 0.04, 1]] select _primary);
    _ctrl ctrlSetTextColor ([[1, 1, 1, 1], [0.118, 0.071, 0, 1]] select _primary);
    _ctrl
};
private _fnc_card = {
    params ["_n", "_top", "_height", ["_colour", [1, 1, 1, 0.05]]];
    ([IDC_CARD0 + _n, _top, _height] call _fnc_place) ctrlSetBackgroundColor _colour;
};
private _fnc_time = {
    private _hour = floor daytime;
    private _minute = floor ((daytime - _hour) * 60);
    format ["%1:%2%3", _hour, ["", "0"] select (_minute < 10), _minute]
};
private _fnc_status = {
    (_display displayCtrl IDC_STATUS) ctrlSetStructuredText parseText format [
        "<t align='left' size='%3' font='RobotoCondensedBold'>%1</t><t align='right' size='%4' color='#8b98b3'>%2</t>",
        call _fnc_time, _factionName, 24 call _fnc_px, 22 call _fnc_px];
};
// Players to pick from: everyone spawned in except you, optionally within range.
private _fnc_players = {
    params [["_range", -1]];
    private _list = allPlayers select {
        _x != player && { alive _x } && { !isObjectHidden _x } && { _range < 0 || { player distance _x <= _range } }
    };
    [_list, [], { name _x }] call BIS_fnc_sortBy
};
private _fnc_fillPlayers = {
    params ["_players", "_empty"];
    private _list = _display displayCtrl IDC_LIST2;
    private _keep = lnbCurSelRow _list;
    lnbClear _list;
    ALife_phoneTargets = _players;
    { _list lnbSetValue [[_list lnbAddRow [name _x call _fnc_safe], 0], _forEachIndex]; } forEach _players;
    if (_players isEqualTo []) then {
        _list lnbAddRow [_empty];
        _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
    } else {
        _list lnbSetCurSelRow ((_keep max 0) min (count _players - 1));
    };
};
private _fnc_target = {
    private _list = _display displayCtrl IDC_LIST2;
    private _row = lnbCurSelRow _list;
    if (_row < 0 || { (missionNamespace getVariable ["ALife_phoneTargets", []]) isEqualTo [] }) exitWith { objNull };
    ALife_phoneTargets param [_list lnbValue [_row, 0], objNull]
};
private _fnc_comingSoon = {
    params ["_what"];
    [0, 0, 0.42] call _fnc_card;
    ([IDC_INFO, 0.03, 0.38, 0.05, 0.9] call _fnc_place) ctrlSetStructuredText parseText format [
        "<t size='%2' color='#fbbf24' font='RobotoCondensedBold'>COMING SOON</t><br/><br/><t size='%3' color='#d6dbe2'>%1</t>",
        _what, 22 call _fnc_px, 27 call _fnc_px];
};

switch (_mode) do {
    case "open": {
        if (!isNull (findDisplay IDD_PHONE)) exitWith {};
        createDialog "ALife_Phone";
        [player] remoteExec ["ALife_fnc_requestPhoneData", 2];
    };

    case "onLoad": {
        _args params ["_new"];
        uiNamespace setVariable ["ALife_phoneDisplay", _new];
        _display = _new;
        // Whole-pixel positions and font sizes keep the text sharp.
        {
            (ctrlPosition _x) params ["_px", "_py", "_pw", "_ph"];
            _x ctrlSetPosition [_px call _fnc_snapX, _py call _fnc_snapY, _pw call _fnc_snapX, _ph call _fnc_snapY];
            _x ctrlCommit 0;
            if (ctrlType _x in [0, 1, 2, 4, 102]) then {
                _x ctrlSetFontHeight ((ctrlFontHeight _x) call _fnc_snapY);
            };
        } forEach (allControls _display);
        _display displayAddEventHandler ["KeyDown", {
            params ["_disp", "_key"];
            if (_key != getNumber (missionConfigFile >> "CfgALife" >> "phoneKey")) exitWith { false };
            // Typing in a text box (message, amount): Y is just a letter.
            if (ctrlType (focusedCtrl _disp) == 2) exitWith { false };
            closeDialog 0;
            true
        }];
        ["home"] call ALife_fnc_phone;
    };

    case "home": {
        if (isNull _display) exitWith {};
        ALife_phoneApp = "";
        { (_display displayCtrl _x) ctrlShow false; } forEach _appControls;
        for "_i" from 0 to count _apps - 1 do {
            { (_display displayCtrl (_x + _i)) ctrlShow true; } forEach [IDC_ICON, IDC_LABEL, IDC_TILE];
        };
        (_display displayCtrl IDC_CLOCK) ctrlShow true;
        private _unread = missionNamespace getVariable ["ALife_unread", 0];
        (_display displayCtrl IDC_LABEL) ctrlSetText (["Messages", format ["Messages (%1)", _unread]] select (_unread > 0));

        (_display displayCtrl IDC_BODY) ctrlSetText (["wallpaperTexture"] call ALife_fnc_phoneSettings);

        // The clock ("12:34") over "Sat, 24 Jun", top-left.
        date params ["_year", "_month", "_day"];
        private _months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
        // Day of the week (Zeller's congruence, 0 = Saturday).
        private _m = [_month, _month + 12] select (_month < 3);
        private _y = [_year, _year - 1] select (_month < 3);
        private _weekday = (_day + floor (13 * (_m + 1) / 5) + (_y % 100) + floor ((_y % 100) / 4) + floor ((floor (_y / 100)) / 4) + 5 * floor (_y / 100)) % 7;
        private _hour = floor daytime;
        private _minute = floor ((daytime - _hour) * 60);
        (_display displayCtrl IDC_CLOCK) ctrlSetStructuredText parseText format [
            "<t size='%4' font='RobotoCondensedLight'>%1:%2</t><br/><t size='%5' color='#f1f5f9'>%3</t>",
            _hour, (["", "0"] select (_minute < 10)) + str _minute,
            format ["%1, %2 %3", ["Sat", "Sun", "Mon", "Tue", "Wed", "Thu", "Fri"] select _weekday, _day, _months select ((_month - 1) max 0)],
            58 call _fnc_px, 24 call _fnc_px];
        call _fnc_status;
    };

    case "app": {
        if (isNull _display) exitWith {};
        private _index = _args param [0, 0];
        ALife_phoneApp = _apps select _index;
        for "_i" from 0 to count _apps - 1 do {
            { (_display displayCtrl (_x + _i)) ctrlShow false; } forEach [IDC_ICON, IDC_LABEL, IDC_TILE];
        };
        (_display displayCtrl IDC_CLOCK) ctrlShow false;
        { (_display displayCtrl _x) ctrlShow false; } forEach _appControls;
        { (_display displayCtrl _x) ctrlShow true; } forEach [IDC_HEADER, IDC_BACK, IDC_TITLE, IDC_APPICON];
        (_display displayCtrl IDC_TITLE) ctrlSetText (_titles select _index);
        (_display displayCtrl IDC_APPICON) ctrlSetText format ["ui\icons\%1_ca.paa", ALife_phoneApp];
        (_display displayCtrl IDC_BODY) ctrlSetText getText (missionConfigFile >> "CfgPhone" >> "appBackground");
        (_display displayCtrl IDC_EDIT) ctrlSetText "";
        lnbClear (_display displayCtrl IDC_LIST);
        lnbClear (_display displayCtrl IDC_LIST2);
        (_display displayCtrl IDC_LIST) lnbSetColumnsPos [0.04, 0.72];
        (_display displayCtrl IDC_LIST2) lnbSetColumnsPos [0.04];

        switch (ALife_phoneApp) do {
            case "messages": {
                ALife_unread = 0;
                if (isNil "ALife_phoneChannel") then { ALife_phoneChannel = "player"; };
                if (isNil "ALife_phoneAnon") then { ALife_phoneAnon = false; };
                [0, "INBOX", 0] call _fnc_label;
                [IDC_LIST, 0.05, 0.26] call _fnc_place;
                [0, 0.33, 0.14] call _fnc_card;
                [IDC_INFO, 0.335, 0.13, 0.03, 0.94] call _fnc_place;
                [1, "NEW MESSAGE", 0.5] call _fnc_label;
                [0, "Police", 0.55, 0.06, 0, 0.32] call _fnc_button;
                [1, "EMS", 0.55, 0.06, 0.34, 0.32] call _fnc_button;
                [2, "Player", 0.55, 0.06, 0.68, 0.32] call _fnc_button;
                [IDC_LIST2, 0.63, 0.1] call _fnc_place;
                [2, "", 0.63] call _fnc_label;
                [IDC_MESSAGE, 0.745, 0.12] call _fnc_place;
                [3, "", 0.885, 0.075, 0, 0.48] call _fnc_button;
                [4, "Send", 0.885, 0.075, 0.52, 0.48, true] call _fnc_button;
            };
            case "bank": {
                [0, 0, 0.25, [0.96, 0.62, 0.04, 0.14]] call _fnc_card;
                [IDC_INFO, 0.015, 0.23, 0.04, 0.92] call _fnc_place;
                [0, "SEND MONEY TO", 0.29] call _fnc_label;
                [IDC_LIST2, 0.34, 0.36] call _fnc_place;
                [1, "AMOUNT ($)", 0.72] call _fnc_label;
                [IDC_EDIT, 0.77, 0.075, 0, 0.45] call _fnc_place;
                [0, "Send", 0.77, 0.075, 0.5, 0.5, true] call _fnc_button;
            };
            case "inventory": {
                [0, toUpper _factionName + " ITEMS", 0] call _fnc_label;
                [IDC_LIST, 0.05, 0.34] call _fnc_place;
                [1, format ["GIVE TO (WITHIN %1 M)", getNumber (missionConfigFile >> "CfgALife" >> "giveDistance")], 0.42] call _fnc_label;
                [IDC_LIST2, 0.47, 0.22] call _fnc_place;
                [2, "QTY", 0.72, 0, 0.25] call _fnc_label;
                ([IDC_EDIT, 0.77, 0.075, 0, 0.25] call _fnc_place) ctrlSetText "1";
                [0, "Give", 0.77, 0.075, 0.28, 0.72, true] call _fnc_button;
                [2, "Use", 0.87, 0.07, 0, 0.49] call _fnc_button;
                [1, "Drop", 0.87, 0.07, 0.51, 0.49] call _fnc_button;
            };
            case "wanted": {
                // Police: everyone on the wanted list; the selected player's crimes.
                if (_faction != "cop") exitWith {
                    [0, 0, 0.42] call _fnc_card;
                    ([IDC_INFO, 0.03, 0.38, 0.05, 0.9] call _fnc_place) ctrlSetStructuredText parseText format [
                        "<t size='%1' color='#fca5a5' font='RobotoCondensedBold'>POLICE ONLY</t><br/><br/><t size='%2' color='#d6dbe2'>The wanted list is for the police.</t>",
                        22 call _fnc_px, 27 call _fnc_px];
                };
                [0, "WANTED", 0] call _fnc_label;
                [IDC_LIST, 0.05, 0.5] call _fnc_place;
                (_display displayCtrl IDC_LIST) lnbSetColumnsPos [0.02, 0.62];
                [1, 0.57, 0.41] call _fnc_card;
                [IDC_INFO, 0.58, 0.39, 0.04, 0.92] call _fnc_place;
                ALife_wantedBoard = [];
                ALife_wantedCrimes = [];
                [player, ""] remoteExecCall ["ALife_fnc_wantedBoard", 2];
            };
            case "market": {
                // Live market prices: a filter, the items, and the selected one's details.
                [0, "SHOW", 0] call _fnc_label;
                private _combo = [IDC_COMBO, 0.05, 0.07] call _fnc_place;
                [IDC_LIST, 0.13, 0.55] call _fnc_place;
                (_display displayCtrl IDC_LIST) lnbSetColumnsPos [0.04, 0.58];
                [1, 0.7, 0.28] call _fnc_card;
                [IDC_INFO, 0.71, 0.27, 0.04, 0.92] call _fnc_place;
                ALife_phoneFilling = true;
                lbClear _combo;
                { _combo lbSetData [_combo lbAdd (_x select 1), _x select 0]; } forEach [["shop", "Shop items"], ["resources", "Resources"], ["all", "Everything"]];
                _combo lbSetCurSel ((["shop", "resources", "all"] find (missionNamespace getVariable ["ALife_marketFilter", "shop"])) max 0);
                ALife_phoneFilling = false;
                // Prices move while you watch.
                [] spawn {
                    while { (missionNamespace getVariable ["ALife_phoneApp", ""]) == "market" && { !isNull (findDisplay 5000) } } do {
                        uiSleep 5;
                        if ((missionNamespace getVariable ["ALife_phoneApp", ""]) == "market") then { ["refresh"] call ALife_fnc_phone; };
                    };
                };
            };
            case "playerid": {
                [0, 0, 0.36, [0.08, 0.63, 0.59, 0.16]] call _fnc_card;
                [IDC_INFO, 0.02, 0.33, 0.04, 0.92] call _fnc_place;
                [0, "LICENCES", 0.4] call _fnc_label;
                [IDC_LIST, 0.45, 0.48] call _fnc_place;
            };
            case "settings": {
                [0, "VIEW DISTANCE", 0] call _fnc_label;
                private _combo = [IDC_COMBO, 0.05, 0.07] call _fnc_place;
                [1, "GRASS  /  HUD", 0.16] call _fnc_label;
                [1, "", 0.21, 0.075, 0, 0.49] call _fnc_button;
                [2, "", 0.21, 0.075, 0.51, 0.49] call _fnc_button;
                [2, "WALLPAPER", 0.32] call _fnc_label;
                private _combo2 = [IDC_COMBO2, 0.37, 0.07] call _fnc_place;
                [IDC_INFO, 0.48, 0.2] call _fnc_place;
                // Fill the drop-downs; picking an option applies it straight away.
                (["get"] call ALife_fnc_phoneSettings) params ["_current", "", "_currentWallpaper"];
                ALife_phoneFilling = true;
                lbClear _combo2;
                {
                    private _row = _combo2 lbAdd getText (_x >> "displayName");
                    _combo2 lbSetData [_row, configName _x];
                    if (configName _x == _currentWallpaper) then { _combo2 lbSetCurSel _row; };
                } forEach ("true" configClasses (missionConfigFile >> "CfgPhone" >> "Wallpapers"));
                lbClear _combo;
                {
                    private _row = _combo lbAdd format ["%1 m", _x];
                    _combo lbSetValue [_row, _x];
                    if (_x == _current) then { _combo lbSetCurSel _row; };
                } forEach [500, 1000, 1500, 2000, 2500, 3000, 3500, 4000, 5000, 6000];
                ALife_phoneFilling = false;
            };
            case "perks": {
                // The talent tree: pick a branch (skill); its level and points,
                // its perks, the selected perk's details, and Learn.
                [IDC_COMBO, 0, 0.065] call _fnc_place;
                [0, "", 0.08] call _fnc_label;
                [1, "", 0.125] call _fnc_label;
                [IDC_LIST, 0.18, 0.38] call _fnc_place;
                (_display displayCtrl IDC_LIST) lnbSetColumnsPos [0.04, 0.78];
                [0, 0.58, 0.28] call _fnc_card;
                [IDC_INFO, 0.59, 0.26, 0.04, 0.92] call _fnc_place;
                [0, "Learn", 0.88, 0.075, 0, 1, true] call _fnc_button;
            };
            case "gang": { ["Create or join a gang, invite members, manage ranks and the gang bank."] call _fnc_comingSoon; };
            case "keys": {
                // Your vehicles and the ones you have a key to, out in the
                // world: "{car} - {distance}", nearest first (live).
                [0, "YOUR KEYS", 0] call _fnc_label;
                [IDC_LIST, 0.05, 0.36] call _fnc_place;
                [IDC_INFO, 0.43, 0.13] call _fnc_place;
                [1, format ["GIVE A KEY TO (WITHIN %1 M)", getNumber (missionConfigFile >> "CfgALife" >> "Keys" >> "giveRange")], 0.57] call _fnc_label;
                [IDC_LIST2, 0.62, 0.17] call _fnc_place;
                [0, "Lock / Unlock", 0.82, 0.075, 0, 0.49, true] call _fnc_button;
                [1, "Give key", 0.82, 0.075, 0.51, 0.49] call _fnc_button;
                [2, "Show on map", 0.91, 0.065] call _fnc_button;
                [] spawn {
                    while { (missionNamespace getVariable ["ALife_phoneApp", ""]) == "keys" && { !isNull (findDisplay IDD_PHONE) } } do {
                        uiSleep 1;
                        if ((missionNamespace getVariable ["ALife_phoneApp", ""]) == "keys") then { ["refresh"] call ALife_fnc_phone; };
                    };
                };
            };
            case "admin": {
                // Staff with game.admin (website permissions): open the admin menu.
                private _perms = _data getOrDefault ["perms", []];
                private _owner = (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners");
                if (!_owner && { !("game.admin" in _perms) }) exitWith {
                    [0, 0, 0.42] call _fnc_card;
                    ([IDC_INFO, 0.03, 0.38, 0.05, 0.9] call _fnc_place) ctrlSetStructuredText parseText format [
                        "<t size='%1' color='#fbbf24' font='RobotoCondensedBold'>STAFF ONLY</t><br/><br/><t size='%2' color='#d6dbe2'>The admin tools are for the staff team. What each rank can do is set on the website (Admin, Roles).</t>",
                        22 call _fnc_px, 27 call _fnc_px];
                };
                [0, 0, 0.42] call _fnc_card;
                ([IDC_INFO, 0.03, 0.38, 0.05, 0.9] call _fnc_place) ctrlSetStructuredText parseText format [
                    "<t size='%1' color='#fbbf24' font='RobotoCondensedBold'>ADMIN</t><br/><br/><t size='%2' color='#d6dbe2'>%3<br/>%4</t>",
                    22 call _fnc_px, 27 call _fnc_px,
                    (((_data getOrDefault ["staffRank", ""]) splitString "_") apply { (toUpper (_x select [0, 1])) + (_x select [1]) }) joinString " ",
                    if (_owner) then { "Server owner: every tool." } else { format ["%1 permissions from the website.", count _perms] }];
                [0, "Open admin menu", 0.5, 0.08, 0, 1, true] call _fnc_button;
                if (missionNamespace getVariable ["ALife_adminSpectating", false]) then { [1, "Stop spectating", 0.6, 0.075] call _fnc_button; };
            };
        };
        ["refresh"] call ALife_fnc_phone;
    };

    case "refresh": {
        if (isNull _display) exitWith {};
        call _fnc_status;
        private _info = _display displayCtrl IDC_INFO;

        switch (missionNamespace getVariable ["ALife_phoneApp", ""]) do {
            case "": { ["home"] call ALife_fnc_phone; };

            case "messages": {
                private _list = _display displayCtrl IDC_LIST;
                private _keep = lnbCurSelRow _list;
                lnbClear _list;
                private _inbox = missionNamespace getVariable ["ALife_inbox", []];
                {
                    _x params ["_from", "_text", "_time"];
                    _list lnbAddRow [_from call _fnc_safe, _time];
                } forEach _inbox;
                if (_inbox isEqualTo []) then {
                    _list lnbAddRow ["No messages yet", ""];
                    _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
                    _info ctrlSetStructuredText parseText format ["<t size='%1' color='#8b98b3'>Messages you receive show up here.</t>", 26 call _fnc_px];
                } else {
                    _list lnbSetCurSelRow ((_keep max 0) min (count _inbox - 1));
                    ["select", IDC_LIST, lnbCurSelRow _list] call ALife_fnc_phone;
                };

                {
                    _x params ["_n", "_channel"];
                    private _button = _display displayCtrl (IDC_BUTTON + _n);
                    private _on = ALife_phoneChannel == _channel;
                    _button ctrlSetBackgroundColor ([[1, 1, 1, 0.09], [1, 1, 1, 0.85]] select _on);
                    _button ctrlSetTextColor ([[1, 1, 1, 1], [0.118, 0.071, 0, 1]] select _on);
                } forEach [[0, "police"], [1, "ems"], [2, "player"]];

                private _toPlayer = ALife_phoneChannel == "player";
                (_display displayCtrl IDC_LIST2) ctrlShow _toPlayer;
                (_display displayCtrl (IDC_LABEL0 + 2)) ctrlShow !_toPlayer;
                (_display displayCtrl (IDC_LABEL0 + 2)) ctrlSetText (["Goes to every on-duty police officer.", "Goes to every on-duty medic."] select (ALife_phoneChannel == "ems"));
                if (_toPlayer) then { [[] call _fnc_players, "Nobody else is online"] call _fnc_fillPlayers; };
                (_display displayCtrl (IDC_BUTTON + 3)) ctrlSetText (["Anonymous: Off", "Anonymous: On"] select ALife_phoneAnon);
            };

            case "bank": {
                _info ctrlSetStructuredText parseText format [
                    "<t size='%4' color='#f5c26b' font='RobotoCondensedBold'>%1 ACCOUNT</t><br/><t size='%5' font='RobotoCondensedBold'>%2</t><br/><t size='%6' color='#d6dbe2'>Cash on hand  </t><t size='%6' font='RobotoCondensedBold'>%3</t>",
                    toUpper _factionName, (_data getOrDefault ["bank", 0]) call _fnc_money, (_data getOrDefault ["cash", 0]) call _fnc_money,
                    22 call _fnc_px, 54 call _fnc_px, 26 call _fnc_px];
                [[] call _fnc_players, "Nobody else is online"] call _fnc_fillPlayers;
            };

            case "keys": {
                private _uid = getPlayerUID player;
                private _cars = vehicles select {
                    alive _x && { (_x getVariable ["alife_owner", ""]) == _uid || { _uid in (_x getVariable ["alife_keys", []]) } }
                };
                _cars = [_cars, [], { player distance _x }] call BIS_fnc_sortBy;
                private _fnc_dist = {
                    private _m = player distance _this;
                    if (_m < 1000) then { format ["%1 m", round _m] } else { format ["%1 km", (round (_m / 100)) / 10] }
                };
                private _list = _display displayCtrl IDC_LIST;
                private _row = lnbCurSelRow _list;
                private _keep = if (_row < 0) then { "" } else { _list lnbData [_row, 0] };
                ALife_phoneFilling = true;
                lnbClear _list;
                {
                    private _name = getText (configFile >> "CfgVehicles" >> typeOf _x >> "displayName");
                    private _r = _list lnbAddRow [format ["%1 - %2", _name, _x call _fnc_dist], ["Unlocked", "Locked"] select (locked _x >= 2)];
                    _list lnbSetData [[_r, 0], netId _x];
                    _list lnbSetPicture [[_r, 0], getText (configFile >> "CfgVehicles" >> typeOf _x >> "picture")];
                    _list lnbSetColor [[_r, 1], [[0.29, 0.81, 0.59, 1], [0.98, 0.75, 0.14, 1]] select (locked _x >= 2)];
                    if (netId _x == _keep) then { _list lnbSetCurSelRow _r; };
                } forEach _cars;
                if (_cars isEqualTo []) then {
                    _list lnbAddRow ["No vehicles out", ""];
                    _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
                } else {
                    if (lnbCurSelRow _list < 0) then { _list lnbSetCurSelRow 0; };
                };
                ALife_phoneFilling = false;
                // The selected one.
                private _veh = if (_cars isEqualTo []) then { objNull } else { objectFromNetId (_list lnbData [(lnbCurSelRow _list) max 0, 0]) };
                (_display displayCtrl IDC_INFO) ctrlSetStructuredText parseText (if (isNull _veh) then {
                    format ["<t size='%1' color='#8b98b3'>Vehicles you own or have a key to show here when they're out of the garage.</t>", 22 call _fnc_px]
                } else {
                    private _mine = (_veh getVariable ["alife_owner", ""]) == _uid;
                    format ["<t size='%1' font='RobotoCondensedBold'>%2</t><t size='%3' color='#8b98b3'>   %4</t><br/><t size='%3' color='#8b98b3'>%5   Fuel %6%%   %7</t>",
                        26 call _fnc_px, getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName") call _fnc_safe, 22 call _fnc_px,
                        (_veh getVariable ["alife_plate", ""]) call _fnc_safe, ["A key you were given", "Yours"] select _mine,
                        round (fuel _veh * 100), _veh call _fnc_dist]
                });
                [[getNumber (missionConfigFile >> "CfgALife" >> "Keys" >> "giveRange")] call _fnc_players, "Nobody nearby"] call _fnc_fillPlayers;
            };
            case "inventory": {
                private _list = _display displayCtrl IDC_LIST;
                private _keep = lnbCurSelRow _list;
                lnbClear _list;
                private _items = (_data getOrDefault ["items", []]) select { (_x select 1) > 0 };
                // Cash on hand first (physical money: give it or drop it like an item).
                private _cash = _data getOrDefault ["cash", 0];
                if (_cash > 0) then {
                    private _row = _list lnbAddRow ["Cash", _cash call _fnc_money];
                    _list lnbSetData [[_row, 0], "cash"];
                    _list lnbSetPicture [[_row, 0], getText (missionConfigFile >> "CfgALife" >> "cashIcon")];
                    _items = [["cash", _cash]] + _items; // keeps the row count right below
                };
                {
                    _x params ["_class", "_count"];
                    if (_class == "cash") then { continue; };
                    private _row = _list lnbAddRow [getText (missionConfigFile >> "CfgItems" >> _class >> "displayName"), format ["x%1", _count]];
                    _list lnbSetData [[_row, 0], _class];
                    _list lnbSetPicture [[_row, 0], getText (missionConfigFile >> "CfgItems" >> _class >> "icon")];
                } forEach _items;
                if (_items isEqualTo []) then {
                    _list lnbAddRow ["No items", ""];
                    _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
                } else {
                    _list lnbSetCurSelRow ((_keep max 0) min (count _items - 1));
                };
                [[getNumber (missionConfigFile >> "CfgALife" >> "giveDistance")] call _fnc_players, "Nobody nearby"] call _fnc_fillPlayers;
            };

            case "wanted": {
                if (_faction != "cop") exitWith {};
                private _list = _display displayCtrl IDC_LIST;
                private _keep = _list lnbData [(lnbCurSelRow _list) max 0, 0];
                private _board = missionNamespace getVariable ["ALife_wantedBoard", []];
                lnbClear _list;
                {
                    _x params ["_uid", "_who", "_bounty", "_count"];
                    private _online = (allPlayers findIf { getPlayerUID _x == _uid }) >= 0;
                    private _row = _list lnbAddRow [(_who call _fnc_safe) + (["", "  (online)"] select _online), _bounty call _fnc_money];
                    _list lnbSetData [[_row, 0], _uid];
                    _list lnbSetColor [[_row, 1], [0.97, 0.44, 0.41, 1]];
                    if (_uid == _keep) then { _list lnbSetCurSelRow _row; };
                } forEach _board;
                private _info = _display displayCtrl IDC_INFO;
                if (_board isEqualTo []) exitWith {
                    _list lnbAddRow ["Nobody is wanted", ""];
                    _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
                    _info ctrlSetStructuredText parseText format ["<t size='%1' color='#8b98b3'>Add crimes to a civilian: Windows on them, Wanted.</t>", 22 call _fnc_px];
                };
                if (lnbCurSelRow _list < 0) then { _list lnbSetCurSelRow 0; };
                // The selected player's crimes (fetched when selected).
                (missionNamespace getVariable ["ALife_wantedCrimes", []]) params [["_for", ""], ["_crimes", []]];
                private _sel = _list lnbData [lnbCurSelRow _list, 0];
                if (_for != _sel) exitWith {
                    _info ctrlSetStructuredText parseText format ["<t size='%1' color='#8b98b3'>Loading...</t>", 22 call _fnc_px];
                    [player, _sel] remoteExecCall ["ALife_fnc_wantedBoard", 2];
                };
                _info ctrlSetStructuredText parseText format ["<t size='%1' font='RobotoCondensedBold'>CRIMES</t><br/>%2", 22 call _fnc_px,
                    (_crimes apply {
                        _x params ["", "_key", "_amount"];
                        format ["<t size='%3'>%1</t><t size='%3' color='#fca5a5' align='right'>%2</t>",
                            getText (missionConfigFile >> "CfgCrimes" >> _key >> "name"), _amount call _fnc_money, 22 call _fnc_px]
                    }) joinString "<br/>"];
            };

            case "market": {
                private _list = _display displayCtrl IDC_LIST;
                private _keep = _list lnbData [(lnbCurSelRow _list) max 0, 0];
                private _filter = missionNamespace getVariable ["ALife_marketFilter", "shop"];
                // Resources are what traders buy (VirtualShops buys[]): shown at the
                // trader's price. Everything else at what a shop charges.
                private _resources = [];
                { _resources append getArray (_x >> "buys"); } forEach ("true" configClasses (missionConfigFile >> "VirtualShops"));
                private _rows = ("true" configClasses (missionConfigFile >> "CfgMarket")) apply { configName _x } select {
                    switch (_filter) do { case "shop": { !(_x in _resources) }; case "resources": { _x in _resources }; default { true }; }
                };
                lnbClear _list;
                {
                    private _selling = _x in _resources;
                    private _price = [_x, _selling] call ALife_fnc_marketPrice;
                    private _base = getNumber (missionConfigFile >> "CfgMarket" >> _x >> (["buyPrice", "sellPrice"] select _selling));
                    private _change = if (_base > 0) then { round ((_price / _base - 1) * 100) } else { 0 };
                    private _row = _list lnbAddRow [getText (missionConfigFile >> "CfgItems" >> _x >> "displayName"),
                        format ["%1  %2", _price call _fnc_money, if (_change == 0) then { "" } else { format ["%1%2%%", ["", "+"] select (_change > 0), _change] }]];
                    _list lnbSetData [[_row, 0], _x];
                    _list lnbSetPicture [[_row, 0], getText (missionConfigFile >> "CfgItems" >> _x >> "icon")];
                    if (_change != 0) then { _list lnbSetColor [[_row, 1], [[0.97, 0.44, 0.41, 1], [0.29, 0.81, 0.59, 1]] select (_change > 0)]; };
                    if (_x == _keep) then { _list lnbSetCurSelRow _row; };
                } forEach _rows;
                if (lnbCurSelRow _list < 0 && { (lnbSize _list) select 0 > 0 }) then { _list lnbSetCurSelRow 0; };
                ["select", IDC_LIST, lnbCurSelRow _list] call ALife_fnc_phone;
            };

            case "perks": {
                // The branch picked in the combo (ALife_perkSkill), first one by default.
                private _skillClasses = ("true" configClasses (missionConfigFile >> "CfgSkills")) apply { configName _x };
                private _skill = missionNamespace getVariable ["ALife_perkSkill", _skillClasses param [0, "mining"]];
                if !(_skill in _skillClasses) then { _skill = _skillClasses param [0, "mining"]; ALife_perkSkill = _skill; };
                private _scfg = missionConfigFile >> "CfgSkills" >> _skill;
                private _perks = _data getOrDefault ["perks", []];
                private _fnc_xpOf = {
                    private _want = _this;
                    private _found = 0;
                    { if (_x isEqualTypeParams ["", 0] && { (_x select 0) == _want }) then { _found = _x select 1; }; } forEach (_data getOrDefault ["skills", []]);
                    _found
                };
                private _xp = _skill call _fnc_xpOf;
                // The picker: every branch with its level and unspent points.
                private _combo = _display displayCtrl IDC_COMBO;
                ALife_phoneFilling = true;
                lbClear _combo;
                {
                    private _sx = _x call _fnc_xpOf;
                    private _sl = ([_x, _sx] call ALife_fnc_skillLevel) select 0;
                    private _sp = [_x, _sx, _perks] call ALife_fnc_perkPoints;
                    private _i = _combo lbAdd format ["%1  (level %2%3)", getText (missionConfigFile >> "CfgSkills" >> _x >> "name"), _sl,
                        if (_sp > 0) then { format [", %1 point%2", _sp, ["s", ""] select (_sp == 1)] } else { "" }];
                    _combo lbSetData [_i, _x];
                } forEach _skillClasses;
                _combo lbSetCurSel ((_skillClasses find _skill) max 0);
                ALife_phoneFilling = false;
                ([_skill, _xp] call ALife_fnc_skillLevel) params ["_level", "_start", "_next"];
                private _points = [_skill, _xp, _perks] call ALife_fnc_perkPoints;
                (_display displayCtrl IDC_LABEL0) ctrlSetText format ["%1  |  LEVEL %2 OF %3", toUpper getText (_scfg >> "name"), _level, getNumber (_scfg >> "maxLevel")];
                (_display displayCtrl (IDC_LABEL0 + 1)) ctrlSetText format ["%1  |  %2 POINT%3 TO SPEND",
                    if (_next < 0) then { "TOP LEVEL" } else { format ["%1 / %2 XP", [_xp] call BIS_fnc_numberText, [_next] call BIS_fnc_numberText] },
                    _points, ["S", ""] select (_points == 1)];

                private _list = _display displayCtrl IDC_LIST;
                private _keep = lnbCurSelRow _list;
                ALife_phoneFilling = true;
                lnbClear _list;
                private _branch = ("true" configClasses (missionConfigFile >> "CfgPerks")) select { getText (_x >> "skill") == _skill };
                {
                    private _rank = [_perks, configName _x] call ALife_fnc_perkRank;
                    private _max = getNumber (_x >> "maxRank");
                    getArray (_x >> "requires") params [["_needPerk", ""], ["_needRank", 0]];
                    private _locked = _needPerk != "" && { ([_perks, _needPerk] call ALife_fnc_perkRank) < _needRank };
                    private _row = _list lnbAddRow [getText (_x >> "name"), format ["%1 / %2", _rank, _max]];
                    _list lnbSetData [[_row, 0], configName _x];
                    private _colour = switch (true) do {
                        case (_rank >= _max): { [0.29, 0.87, 0.5, 1] };     // maxed: green
                        case (_locked): { [0.545, 0.596, 0.702, 1] };       // locked: grey
                        default { [1, 1, 1, 1] };
                    };
                    _list lnbSetColor [[_row, 0], _colour];
                    _list lnbSetColor [[_row, 1], _colour];
                } forEach _branch;
                _list lnbSetCurSelRow ((_keep max 0) min (count _branch - 1));
                ALife_phoneFilling = false;

                // The selected perk: what it does, now and at the next rank.
                private _row = lnbCurSelRow _list;
                private _button = _display displayCtrl IDC_BUTTON;
                if (_row < 0) exitWith { _info ctrlSetStructuredText parseText ""; _button ctrlShow false; };
                private _perk = _list lnbData [_row, 0];
                private _cfg = missionConfigFile >> "CfgPerks" >> _perk;
                private _rank = [_perks, _perk] call ALife_fnc_perkRank;
                private _max = getNumber (_cfg >> "maxRank");
                private _per = getNumber (_cfg >> "perRank");
                private _effect = getText (_cfg >> "effect");
                getArray (_cfg >> "requires") params [["_needPerk", ""], ["_needRank", 0]];
                private _locked = _needPerk != "" && { ([_perks, _needPerk] call ALife_fnc_perkRank) < _needRank };
                private _lines = [format ["<t size='%2' font='RobotoCondensedBold'>%1</t>", getText (_cfg >> "name") call _fnc_safe, 26 call _fnc_px],
                    format ["<t size='%2' color='#d6dbe2'>%1</t>", getText (_cfg >> "description") call _fnc_safe, 22 call _fnc_px]];
                if (_rank > 0) then { _lines pushBack format ["<t size='%2' color='#8b98b3'>Now: </t><t size='%2'>%1</t>", ("+" + str (_rank * _per) + _effect) call _fnc_safe, 22 call _fnc_px]; };
                if (_rank < _max) then { _lines pushBack format ["<t size='%2' color='#8b98b3'>Next rank: </t><t size='%2' color='#4ade80'>%1</t>", ("+" + str ((_rank + 1) * _per) + _effect) call _fnc_safe, 22 call _fnc_px]; };
                if (_locked) then {
                    _lines pushBack format ["<t size='%2' color='#fca5a5'>Needs %1 first</t>",
                        format ["%1 rank %2", getText (missionConfigFile >> "CfgPerks" >> _needPerk >> "name"), _needRank] call _fnc_safe, 22 call _fnc_px];
                };
                _info ctrlSetStructuredText parseText (_lines joinString "<br/>");
                _button ctrlShow true;
                _button ctrlSetText (switch (true) do {
                    case (_rank >= _max): { "Maxed" };
                    case (_locked): { "Locked" };
                    case (_points < 1): { "No points to spend" };
                    default { format ["Learn rank %1 (1 point)", _rank + 1] };
                });
                _button ctrlEnable (_rank < _max && { !_locked } && { _points > 0 });
            };
            case "playerid": {
                private _cop = _data getOrDefault ["copLevel", 0];
                private _medic = _data getOrDefault ["medicLevel", 0];
                private _staff = _data getOrDefault ["staffRank", ""];
                private _staffName = if (_staff == "") then { "" } else {
                    ((_staff splitString "_") apply { (toUpper (_x select [0, 1])) + (_x select [1]) }) joinString " "
                };
                _info ctrlSetStructuredText parseText format [
                    "<t size='%6' color='#5eead4' font='RobotoCondensedBold'>ALTIS IDENTITY CARD</t><br/>" +
                    "<t size='%7' font='RobotoCondensedBold'>%1</t><br/>" +
                    "<t size='%8' color='#d6dbe2'>%2</t><br/><br/>" +
                    "<t size='%9' color='#8b98b3'>Police  </t><t size='%9' font='RobotoCondensedBold'>%3</t><br/>" +
                    "<t size='%9' color='#8b98b3'>EMS  </t><t size='%9' font='RobotoCondensedBold'>%4</t>%5",
                    name player call _fnc_safe, _factionName,
                    ["Not whitelisted", format ["Level %1", _cop]] select (_cop > 0),
                    ["Not whitelisted", format ["Level %1", _medic]] select (_medic > 0),
                    ["", format ["<br/><t size='%2' color='#8b98b3'>Staff  </t><t size='%2' font='RobotoCondensedBold'>%1</t>", _staffName call _fnc_safe, 25 call _fnc_px]] select (_staff != ""),
                    22 call _fnc_px, 42 call _fnc_px, 26 call _fnc_px, 25 call _fnc_px];

                private _list = _display displayCtrl IDC_LIST;
                lnbClear _list;
                private _licences = _data getOrDefault ["licences", []];
                {
                    private _cfg = missionConfigFile >> "CfgLicences" >> _x;
                    _list lnbAddRow [[_x, getText (_cfg >> "displayName")] select (isClass _cfg), ""];
                } forEach _licences;
                if (_licences isEqualTo []) then {
                    _list lnbAddRow [format ["No %1 licences yet", toLower _factionName], ""];
                    _list lnbSetColor [[0, 0], [0.545, 0.596, 0.702, 1]];
                };
            };

            case "settings": {
                (["get"] call ALife_fnc_phoneSettings) params ["_distance", "_grass", "", "_hudStyle"];
                _info ctrlSetStructuredText parseText format [
                    "<t size='%2' color='#8b98b3'>Your view distance is %1 m. Lower it if the game runs slowly.<br/><br/>The wallpaper shows on the home screen; apps keep the dark background.</t>", _distance, 24 call _fnc_px];
                (_display displayCtrl (IDC_BUTTON + 1)) ctrlSetText (["Grass: Off", "Grass: On"] select _grass);
                (_display displayCtrl (IDC_BUTTON + 2)) ctrlSetText ("HUD: " + (switch (_hudStyle) do { case "rings": { "Rings" }; case "off": { "Off" }; default { "Minimal" }; }));
            };
        };
    };

    case "select": {
        _args params ["_idc", "_row"];
        if (isNull _display || { _row < 0 }) exitWith {};
        if (ALife_phoneApp == "market" && { _idc == IDC_COMBO }) exitWith {
            if (missionNamespace getVariable ["ALife_phoneFilling", false]) exitWith {};
            ALife_marketFilter = (_display displayCtrl IDC_COMBO) lbData _row;
            ["refresh"] call ALife_fnc_phone;
        };
        if (ALife_phoneApp == "wanted" && { _idc == IDC_LIST }) exitWith { ["refresh"] call ALife_fnc_phone; };
        if (ALife_phoneApp == "perks" && { _idc == IDC_LIST }) exitWith {
            if (!(missionNamespace getVariable ["ALife_phoneFilling", false])) then { ["refresh"] call ALife_fnc_phone; };
        };
        if (ALife_phoneApp == "perks" && { _idc == IDC_COMBO }) exitWith {
            if (missionNamespace getVariable ["ALife_phoneFilling", false]) exitWith {};
            ALife_perkSkill = (_display displayCtrl IDC_COMBO) lbData _row;
            (_display displayCtrl IDC_LIST) lnbSetCurSelRow 0;
            ["refresh"] call ALife_fnc_phone;
        };
        if (ALife_phoneApp == "keys" && { _idc == IDC_LIST }) exitWith {
            if (!(missionNamespace getVariable ["ALife_phoneFilling", false])) then { ["refresh"] call ALife_fnc_phone; };
        };
        if (ALife_phoneApp == "market" && { _idc == IDC_LIST }) exitWith {
            private _class = (_display displayCtrl IDC_LIST) lnbData [_row, 0];
            private _cfg = missionConfigFile >> "CfgMarket" >> _class;
            if (!isClass _cfg) exitWith {};
            private _buy = [_class] call ALife_fnc_marketPrice;
            private _sell = [_class, true] call ALife_fnc_marketPrice;
            private _have = 0;
            { if ((_x select 0) == _class) then { _have = _x select 1; }; } forEach (_data getOrDefault ["items", []]);
            private _change = round ((_buy / (getNumber (_cfg >> "buyPrice") max 1) - 1) * 100);
            (_display displayCtrl IDC_INFO) ctrlSetStructuredText parseText format [
                "<t size='%7' font='RobotoCondensedBold'>%1</t>%9<br/><t size='%8' color='#8b98b3'>Shops sell </t><t size='%8'>%2</t><t size='%8' color='#8b98b3'>   Traders pay </t><t size='%8'>%3</t><br/><t size='%8' color='#8b98b3'>%4 base price</t><br/><t size='%8' color='#8b98b3'>You carry </t><t size='%8'>%5</t>%6",
                getText (missionConfigFile >> "CfgItems" >> _class >> "displayName") call _fnc_safe, _buy call _fnc_money, _sell call _fnc_money,
                if (_change == 0) then { "At the" } else { format ["<t color='%1'>%2%3%%</t> on the", ["#fca5a5", "#4ade80"] select (_change > 0), ["", "+"] select (_change > 0), _change] },
                _have, if (_have > 0) then { format ["<t size='%2' color='#8b98b3'> (worth %1)</t>", (_sell * _have) call _fnc_money, 22 call _fnc_px] } else { "" },
                26 call _fnc_px, 22 call _fnc_px,
                // Weight and whether it's legal, beside the name.
                format ["<t size='%1' color='#8b98b3'>   weight %2   </t><t size='%1' color='%4'>%3</t>", 22 call _fnc_px,
                    getNumber (missionConfigFile >> "CfgItems" >> _class >> "weight"),
                    ["Legal", "Illegal"] select (getNumber (missionConfigFile >> "CfgItems" >> _class >> "illegal") == 1),
                    ["#4ade80", "#f87168"] select (getNumber (missionConfigFile >> "CfgItems" >> _class >> "illegal") == 1)]];
        };
        if (_idc == IDC_COMBO) exitWith {
            if (missionNamespace getVariable ["ALife_phoneFilling", false]) exitWith {};
            ["viewDistance", (_display displayCtrl IDC_COMBO) lbValue _row] call ALife_fnc_phoneSettings;
            ["refresh"] call ALife_fnc_phone;
        };
        if (_idc == IDC_COMBO2) exitWith {
            if (missionNamespace getVariable ["ALife_phoneFilling", false]) exitWith {};
            ["wallpaper", (_display displayCtrl IDC_COMBO2) lbData _row] call ALife_fnc_phoneSettings;
        };
        if (ALife_phoneApp == "messages" && { _idc == IDC_LIST }) then {
            private _inbox = missionNamespace getVariable ["ALife_inbox", []];
            if (_row < count _inbox) then {
                (_inbox select _row) params ["_from", "_text", "_time"];
                (_display displayCtrl IDC_INFO) ctrlSetStructuredText parseText format [
                    "<t size='%4' color='#8b98b3'>%1  |  %2</t><br/><t size='%5'>%3</t>",
                    _from call _fnc_safe, _time, _text call _fnc_safe, 22 call _fnc_px, 27 call _fnc_px];
            };
        };
    };

    case "button": {
        _args params ["_n"];
        if (isNull _display) exitWith {};

        switch (ALife_phoneApp) do {
            case "perks": {
                private _list = _display displayCtrl IDC_LIST;
                private _row = lnbCurSelRow _list;
                if (_row < 0) exitWith { ["Pick a perk first.", "warning"] call ALife_fnc_toast; };
                [player, _list lnbData [_row, 0]] remoteExecCall ["ALife_fnc_skillsLearn", 2];
            };
            case "keys": {
                private _list = _display displayCtrl IDC_LIST;
                private _row = lnbCurSelRow _list;
                private _veh = if (_row < 0) then { objNull } else { objectFromNetId (_list lnbData [_row, 0]) };
                if (isNull _veh || { !alive _veh }) exitWith { ["Pick a vehicle first.", "warning"] call ALife_fnc_toast; };
                switch (_n) do {
                    case 0: {
                        // Lock / unlock: a key fob, within Keys >> range.
                        if (player distance _veh > getNumber (missionConfigFile >> "CfgALife" >> "Keys" >> "range")) exitWith { ["It's too far away for the key to reach.", "warning"] call ALife_fnc_toast; };
                        [player, _veh] remoteExecCall ["ALife_fnc_vehicleLock", 2];
                        [] spawn { uiSleep 0.6; ["refresh"] call ALife_fnc_phone; };
                    };
                    case 1: {
                        if ((_veh getVariable ["alife_owner", ""]) != getPlayerUID player) exitWith { ["Only the owner can give keys.", "warning"] call ALife_fnc_toast; };
                        private _target = call _fnc_target;
                        if (isNull _target) exitWith { ["Pick who to give a key to.", "warning"] call ALife_fnc_toast; };
                        [player, "giveKey", _veh, _target] remoteExecCall ["ALife_fnc_vehicleAction", 2];
                    };
                    case 2: {
                        // A marker on your map for a minute.
                        deleteMarkerLocal "alife_keyMarker";
                        private _m = createMarkerLocal ["alife_keyMarker", getPosWorld _veh];
                        _m setMarkerTypeLocal "mil_pickup";
                        _m setMarkerColorLocal "ColorOrange";
                        _m setMarkerTextLocal format ["%1 %2", getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName"), _veh getVariable ["alife_plate", ""]];
                        ["It's marked on your map.", "info"] call ALife_fnc_toast;
                        [] spawn { uiSleep 60; deleteMarkerLocal "alife_keyMarker"; };
                    };
                };
            };
            case "inventory": {
                private _list = _display displayCtrl IDC_LIST;
                private _row = lnbCurSelRow _list;
                private _class = if (_row < 0) then { "" } else { _list lnbData [_row, 0] };
                private _qty = floor parseNumber ctrlText (_display displayCtrl IDC_EDIT);
                if (_class == "") exitWith { ["Pick an item first.", "warning"] call ALife_fnc_toast; };
                // Use: one of it (eat, heal, repair, ...), as its CfgItems `use` says.
                if (_n == 2) exitWith { [_class] spawn ALife_fnc_useItem; };
                if (_qty < 1) exitWith { [["Enter how many.", "Enter an amount ($)."] select (_class == "cash"), "warning"] call ALife_fnc_toast; };
                if (_n == 0) then {
                    private _target = call _fnc_target;
                    if (isNull _target) exitWith { ["Pick who to give it to.", "warning"] call ALife_fnc_toast; };
                    [player, _target, _class, _qty] remoteExec ["ALife_fnc_giveItem", 2];
                } else {
                    // Drop: into a bag at your feet (cash: a money stack). Windows key to pick it up.
                    player playActionNow "PutDown";
                    if (_class == "cash") then {
                        [player, "", "store", [], _qty] remoteExecCall ["ALife_fnc_containerTransfer", 2];
                    } else {
                        [player, "", "store", [[_class, _qty]], 0] remoteExecCall ["ALife_fnc_containerTransfer", 2];
                    };
                };
            };

            case "bank": {
                private _target = call _fnc_target;
                private _amount = floor parseNumber ctrlText (_display displayCtrl IDC_EDIT);
                if (isNull _target) exitWith { ["Pick who to send it to.", "warning"] call ALife_fnc_toast; };
                if (_amount < 1) exitWith { ["Enter an amount.", "warning"] call ALife_fnc_toast; };
                [player, _target, _amount] remoteExec ["ALife_fnc_bankTransfer", 2];
                (_display displayCtrl IDC_EDIT) ctrlSetText "";
            };

            case "messages": {
                switch (_n) do {
                    case 0: { ALife_phoneChannel = "police"; ["refresh"] call ALife_fnc_phone; };
                    case 1: { ALife_phoneChannel = "ems"; ["refresh"] call ALife_fnc_phone; };
                    case 2: { ALife_phoneChannel = "player"; ["refresh"] call ALife_fnc_phone; };
                    case 3: { ALife_phoneAnon = !ALife_phoneAnon; ["refresh"] call ALife_fnc_phone; };
                    case 4: {
                        private _text = ctrlText (_display displayCtrl IDC_MESSAGE);
                        private _target = [objNull, call _fnc_target] select (ALife_phoneChannel == "player");
                        if ((_text splitString " ") isEqualTo []) exitWith { ["Type a message first.", "warning"] call ALife_fnc_toast; };
                        if (ALife_phoneChannel == "player" && { isNull _target }) exitWith { ["Pick who to message.", "warning"] call ALife_fnc_toast; };
                        [player, ALife_phoneChannel, _target, _text, ALife_phoneAnon] remoteExec ["ALife_fnc_sendMessage", 2];
                        (_display displayCtrl IDC_MESSAGE) ctrlSetText "";
                    };
                };
            };

            case "admin": {
                if (_n == 0) then { ["open"] call ALife_fnc_adminPanel; };
                if (_n == 1) then {
                    player switchCamera "INTERNAL";
                    ALife_adminSpectating = false;
                    ["app", 7] call ALife_fnc_phone;
                };
            };

            case "settings": {
                if (_n == 1) then { ["toggleGrass"] call ALife_fnc_phoneSettings; };
                if (_n == 2) then { ["cycleHud"] call ALife_fnc_phoneSettings; };
                ["refresh"] call ALife_fnc_phone;
            };
        };
    };
};
