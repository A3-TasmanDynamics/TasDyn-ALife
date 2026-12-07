/*
    ALife_fnc_admin (client)

    The admin player window (ui\admin.hpp), opened from the admin panel's
    Players row (ALife_fnc_adminPanel: Left Shift + F1 -- CfgALife >>
    adminKey -- or the phone's Admin app; also on the death and spawn
    screens, where it opens on top of them). What a staff member can do
    comes from their website permissions (loaded with their character:
    ALife_phone "perms") -- server owners (CfgALife >> owners[]) get
    everything: only those buttons are shown, and the server checks every
    action again (ALife_fnc_adminAction), which also logs the important ones
    to the staff log / #staff-log. The plan: docs/ADMIN_MENU.md.

    Left: every player, searchable by name or Steam UID and filtered by
    faction or staff; staff first; flags for downed / restrained / frozen /
    in the spawn menu. Double-click one to spectate them.

    Tabs:
      Player - who they are (live: health, grid, distance, state; from the
               server: cash, bank, bounty, jail, gang, rank, licences) and:
          Moderate: Message (game.admin), Warn (game.warn), Freeze /
              unfreeze (game.freeze), Kick (game.kick), Ban (bans.issue;
              Permanent needs bans.permanent)
          Move: Go to, Bring here (game.teleport), Spectate (game.spectate)
          Care & economy: Heal / revive (game.heal), Give cash, Give item,
              Give / take licence (game.spawn), Compensate
              (players.compensate; over $10,000 needs
              players.compensate_large), Their vehicles (game.vehicles)
      Self   - God mode, Invisible (game.self), Player markers
               (game.markers), Map teleport (game.teleport), Heal me
               (game.heal), Stop spectating (game.spectate), Arsenal
               (game.spawn)
      World  - Announce (announce.post); Spawn vehicle (game.spawn);
               Repair / Refuel / Delete the vehicle you're looking at
               (game.vehicles)

    An action that needs something (a reason, an amount, a ban length...)
    opens a row under the page with only those inputs and a confirm button;
    the rest run straight away. Delete vehicle needs a second click.

    Modes:
        ["open"] / ["onLoad", display] / ["refresh"] / ["select"]
        ["hotkey"]       - Left Shift + F1: close this window if it's open,
                           otherwise open / close the admin panel
        ["tab", name]    - "player" / "self" / "world"
        ["action", index] - a button (index in _buttons)
        ["confirm"] / ["cancel"] - the inputs row
        ["dblclick"]     - the player list: spectate
        ["licences", [uid, faction, licences, info]] - from the server
        ["staff", [uids]] - from the server: the staff online
        ["exec", [id, target, args]] - do an action whose inputs are checked
                           (this window and the admin panel); the server
                           checks the permission again
*/

#define IDD 5800
#define IDC_TITLE 5801
#define IDC_COUNT 5802
#define IDC_DETAILS 5803
#define IDC_STATS 5804
#define IDC_LIST 5810
#define IDC_SEARCH 5811
#define IDC_FILTER 5812
#define IDC_REASON 5820
#define IDC_AMOUNT 5821
#define IDC_ACCOUNT 5822
#define IDC_BAN 5823
#define IDC_ITEM 5824
#define IDC_VEHCLASS 5825
#define IDC_LICENCE 5826
#define IDC_FORMLABEL 5827
#define IDC_CONFIRM 5828
#define IDC_CANCEL 5829
#define IDC_FORMBACK 5830
#define IDC_BUTTON 5850
#define IDC_TAB 5880
#define IDC_HEADING 5890

params ["_mode", ["_arg", ""]];

private _display = findDisplay IDD;
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _perms = _data getOrDefault ["perms", []];
private _owner = (getPlayerUID player) in getArray (missionConfigFile >> "CfgALife" >> "owners");
private _can = { _owner || { _this in _perms } };
private _safe = { (_this splitString "<>&") joinString "" };
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };

// [id, label, permission, tab, group, inputs]. Inputs, in the row under
// the page: "message" / "reason" (text, needed), "note" (text, optional),
// "amount", "account", "ban", "item", "licence", "vehclass".
private _buttons = [
    ["message", "Message", "game.admin", "player", "Moderate", ["message"]],
    ["warn", "Warn", "game.warn", "player", "Moderate", ["reason"]],
    ["freeze", "Freeze / unfreeze", "game.freeze", "player", "Moderate", []],
    ["kick", "Kick", "game.kick", "player", "Moderate", ["reason"]],
    ["ban", "Ban", "bans.issue", "player", "Moderate", ["reason", "ban"]],
    ["goto", "Go to", "game.teleport", "player", "Move", []],
    ["bring", "Bring here", "game.teleport", "player", "Move", []],
    ["spectate", "Spectate", "game.spectate", "player", "Move", []],
    ["heal", "Heal / revive", "game.heal", "player", "Care & economy", []],
    ["giveCash", "Give cash", "game.spawn", "player", "Care & economy", ["amount", "note"]],
    ["compensate", "Compensate", "players.compensate", "player", "Care & economy", ["reason", "amount", "account"]],
    ["give", "Give item", "game.spawn", "player", "Care & economy", ["item", "amount"]],
    ["giveLicence", "Give / take licence", "game.spawn", "player", "Care & economy", ["licence"]],
    ["vehicles", "Their vehicles", "game.vehicles", "player", "Care & economy", []],
    ["god", "God mode", "game.self", "self", "You", []],
    ["invisible", "Invisible", "game.self", "self", "You", []],
    ["healSelf", "Heal me", "game.heal", "self", "You", []],
    ["arsenal", "Arsenal", "game.spawn", "self", "You", []],
    ["markers", "Player markers", "game.markers", "self", "See and move", []],
    ["mapTeleport", "Map teleport", "game.teleport", "self", "See and move", []],
    ["stopSpectate", "Stop spectating", "game.spectate", "self", "See and move", []],
    ["announce", "Announce", "announce.post", "world", "Server", ["message"]],
    ["spawnVehicle", "Spawn vehicle", "game.spawn", "world", "Vehicles", ["vehclass"]],
    ["repair", "Repair vehicle", "game.vehicles", "world", "Vehicles", []],
    ["refuel", "Refuel vehicle", "game.vehicles", "world", "Vehicles", []],
    ["deleteVeh", "Delete vehicle", "game.vehicles", "world", "Vehicles", []]
];
private _tabs = [["player", "Player"], ["self", "Self"], ["world", "World"]];
private _inputIdc = createHashMapFromArray [["message", IDC_REASON], ["reason", IDC_REASON], ["note", IDC_REASON], ["amount", IDC_AMOUNT],
    ["account", IDC_ACCOUNT], ["ban", IDC_BAN], ["item", IDC_ITEM], ["licence", IDC_LICENCE], ["vehclass", IDC_VEHCLASS]];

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
private _fnc_toggleText = {
    params ["_id", "_label"];
    switch (_id) do {
        case "god": { format ["%1: %2", _label, ["Off", "On"] select (missionNamespace getVariable ["ALife_adminGod", false])] };
        case "invisible": { format ["%1: %2", _label, ["Off", "On"] select isObjectHidden player] };
        case "markers": { format ["%1: %2", _label, ["Off", "On"] select (missionNamespace getVariable ["ALife_adminMarkers", false])] };
        default { _label };
    };
};
// Hide the inputs row (and forget the pending action).
private _fnc_closeForm = {
    ALife_adminPending = -1;
    { (_display displayCtrl _x) ctrlShow false; } forEach [IDC_FORMBACK, IDC_FORMLABEL, IDC_REASON, IDC_AMOUNT, IDC_ACCOUNT, IDC_BAN, IDC_ITEM, IDC_VEHCLASS, IDC_LICENCE, IDC_CONFIRM, IDC_CANCEL];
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
        private _rank = _data getOrDefault ["staffRank", ""];
        (_display displayCtrl IDC_TITLE) ctrlSetStructuredText parseText format [
            "<t font='RobotoCondensedBold' size='1.25'>ADMIN</t><t color='#8b98b3' size='1.05'>   %1</t>",
            ((_rank splitString "_") apply { (toUpper (_x select [0, 1])) + (_x select [1]) }) joinString " "];

        // The player list's search and filter.
        (_display displayCtrl IDC_SEARCH) ctrlAddEventHandler ["KeyUp", { ["refresh"] call ALife_fnc_admin; }];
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
        { _combo lbSetData [_combo lbAdd getText (_x >> "displayName"), configName _x]; } forEach ("true" configClasses (missionConfigFile >> "CfgItems"));
        _combo lbSetCurSel 0;
        call _fnc_closeForm;

        // The tabs this staff member has anything on.
        private _x0 = 0.345;
        {
            _x params ["_tab", "_label"];
            if ((_buttons findIf { (_x select 3) == _tab && { (_x select 2) call _can } }) >= 0) then {
                private _btn = _display ctrlCreate ["ALife_RscButton", IDC_TAB + _forEachIndex];
                _btn ctrlSetPosition [safezoneX + safezoneW * _x0, safezoneY + safezoneH * 0.16, safezoneW * 0.08, safezoneH * 0.034];
                _btn ctrlCommit 0;
                _btn ctrlSetText _label;
                _btn ctrlAddEventHandler ["ButtonClick", { ["tab", ctrlIDC (_this select 0) - IDC_TAB] call ALife_fnc_admin; }];
                _x0 = _x0 + 0.084;
            };
        } forEach _tabs;

        // The action buttons this staff member can use: per tab, in groups
        // (a heading, then four to a row). The Player tab starts under the
        // player's details.
        private _w = (0.52 - 3 * 0.006) / 4;
        // Per tab: [next y, current group, buttons in its current row].
        private _at = createHashMapFromArray [["player", [0.415, "", 0]], ["self", [0.205, "", 0]], ["world", [0.205, "", 0]]];
        private _heading = 0;
        {
            _x params ["_id", "_label", "_perm", "_tab", "_group"];
            if (_perm call _can) then {
                (_at get _tab) params ["_y0", "_lastGroup", "_n"];
                if (_group != _lastGroup) then {
                    if (_n > 0) then { _y0 = _y0 + 0.042; };     // finish the last row
                    if (_lastGroup != "") then { _y0 = _y0 + 0.012; };
                    private _h = _display ctrlCreate ["ALife_RscText", IDC_HEADING + _heading];
                    _heading = _heading + 1;
                    _h ctrlSetPosition [safezoneX + safezoneW * 0.345, safezoneY + safezoneH * _y0, safezoneW * 0.3, safezoneH * 0.026];
                    _h ctrlSetFontHeight 0.026;
                    _h ctrlSetTextColor [0.984, 0.749, 0.141, 1];
                    _h ctrlSetText toUpper _group;
                    _h ctrlCommit 0;
                    _h setVariable ["alife_tab", _tab];
                    _y0 = _y0 + 0.03;
                    _n = 0;
                };
                private _btn = _display ctrlCreate ["ALife_RscButton", IDC_BUTTON + _forEachIndex];
                _btn ctrlSetPosition [safezoneX + safezoneW * (0.345 + _n * (_w + 0.006)), safezoneY + safezoneH * _y0, safezoneW * _w, safezoneH * 0.036];
                _btn ctrlCommit 0;
                _btn ctrlSetText ([_id, _label] call _fnc_toggleText);
                _btn setVariable ["alife_tab", _tab];
                _btn ctrlSetBackgroundColor ([[1, 1, 1, 0.08], [0.6, 0.15, 0.15, 0.6]] select (_id in ["kick", "ban", "deleteVeh"]));
                _btn ctrlAddEventHandler ["ButtonClick", { ["action", ctrlIDC (_this select 0) - IDC_BUTTON] call ALife_fnc_admin; }];
                _n = _n + 1;
                if (_n == 4) then { _n = 0; _y0 = _y0 + 0.042; };
                _at set [_tab, [_y0, _group, _n]];
            };
        } forEach _buttons;

        // Who's staff: asked from the server (it isn't public).
        [player, "staff", objNull, []] remoteExecCall ["ALife_fnc_adminAction", 2];
        ["tab", (_tabs findIf { (_x select 0) == (missionNamespace getVariable ["ALife_adminTab", "player"]) }) max 0] call ALife_fnc_admin;
        ["refresh"] call ALife_fnc_admin;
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

    case "tab": {
        if (isNull _display) exitWith {};
        private _tab = (_tabs param [_arg, ["player"]]) select 0;
        ALife_adminTab = _tab;
        {
            private _c = _x;
            private _t = _c getVariable ["alife_tab", ""];
            if (_t != "") then { _c ctrlShow (_t == _tab); };
        } forEach (allControls _display);
        (_display displayCtrl IDC_DETAILS) ctrlShow (_tab == "player");
        {
            private _btn = _display displayCtrl (IDC_TAB + _forEachIndex);
            if (!isNull _btn) then {
                private _on = (_x select 0) == _tab;
                _btn ctrlSetBackgroundColor ([[1, 1, 1, 0.08], [0.984, 0.749, 0.141, 0.85]] select _on);
                _btn ctrlSetTextColor ([[1, 1, 1, 1], [0.06, 0.09, 0.165, 1]] select _on);
            };
        } forEach _tabs;
        call _fnc_closeForm;
    };

    case "staff": {
        ALife_adminStaff = _arg;
        ["refresh"] call ALife_fnc_admin;
    };

    case "refresh": {
        if (isNull _display) exitWith {};
        (_display displayCtrl IDC_STATS) ctrlSetStructuredText parseText format [
            "<t align='right' color='#8b98b3'><t color='#ffffff' font='RobotoCondensedBold'>%1</t> online   ·   server up <t color='#ffffff'>%2h %3m</t></t>",
            count allPlayers, floor (serverTime / 3600), floor ((serverTime mod 3600) / 60)];
        private _list = _display displayCtrl IDC_LIST;
        private _search = toLower ctrlText (_display displayCtrl IDC_SEARCH);
        private _filter = (_display displayCtrl IDC_FILTER) lbData lbCurSel (_display displayCtrl IDC_FILTER);
        private _staff = missionNamespace getVariable ["ALife_adminStaff", []];
        private _players = allPlayers select {
            private _p = _x;
            (!isObjectHidden _p || { _p == player } || { "game.admin" call _can })
            && { _search == "" || { (toLower (_p getVariable ["alife_name", name _p])) find _search >= 0 } || { (getPlayerUID _p) find _search >= 0 } }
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
        (_display displayCtrl IDC_COUNT) ctrlSetText format ["PLAYERS (%1%2)", count _players, ["", format [" of %1", count allPlayers]] select (count _players != count allPlayers)];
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
        (_display displayCtrl IDC_DETAILS) ctrlSetStructuredText parseText (if (isNull _t) then {
            "<t color='#8b98b3' size='1.1'>Pick a player on the left (search by name or Steam UID). Double-click one to spectate.</t>"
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
            private _line2 = if (_info isEqualTo []) then { "<t color='#8b98b3'>Loading...</t>" } else {
                private _bits = [
                    format ["<t color='#8b98b3'>Cash </t>%1", ("cash" call _get) call _fnc_money],
                    format ["<t color='#8b98b3'>Bank </t>%1", ("bank" call _get) call _fnc_money]
                ];
                if (("bounty" call _get) isEqualType 0 && { ("bounty" call _get) > 0 }) then { _bits pushBack format ["<t color='#fca5a5'>Bounty %1</t>", ("bounty" call _get) call _fnc_money]; };
                if (("jail" call _get) isEqualType 0 && { ("jail" call _get) > 0 }) then { _bits pushBack format ["<t color='#fbbf24'>In jail %1 min</t>", ceil (("jail" call _get) / 60)]; };
                private _names = (_info param [2, []]) apply { getText (missionConfigFile >> "CfgLicences" >> _x >> "displayName") };
                (_bits joinString "     ") + format ["<br/><t color='#8b98b3'>Licences </t>%1", if (_names isEqualTo []) then { "none" } else { _names joinString ", " }]
            };
            private _tags = [];
            switch (_faction) do { case "cop": { _tags pushBack "<t color='#57a0ff'>Police</t>"; }; case "medic": { _tags pushBack "<t color='#4acf97'>EMS</t>"; }; case "civ": { _tags pushBack "<t color='#b38ce6'>Civilian</t>"; }; };
            if (_info isNotEqualTo []) then {
                if (("rank" call _get) isEqualType "" && { ("rank" call _get) != "" }) then { _tags pushBack (("rank" call _get) call _safe); };
                if (("gang" call _get) isEqualType "" && { ("gang" call _get) != "" }) then { _tags pushBack format ["[%1] %2", ("gang" call _get) call _safe, ("gangName" call _get) call _safe]; };
            };
            if (getPlayerUID _t in (missionNamespace getVariable ["ALife_adminStaff", []])) then { _tags pushBack "<t color='#fbbf24'>Staff</t>"; };
            format ["<t font='RobotoCondensedBold' size='1.35'>%1</t>   <t size='1.05'>%2</t><br/><t color='#8b98b3'>UID </t>%3   <t color='#8b98b3'>Health </t>%4%%   <t color='#8b98b3'>Grid </t>%5   <t color='#8b98b3'>Distance </t>%6 m%7<br/>%8",
                (_t getVariable ["alife_name", name _t]) call _safe, _tags joinString "  ·  ", getPlayerUID _t, round ((1 - damage _t) * 100),
                mapGridPosition _t, round (player distance _t),
                if (_state isEqualTo []) then { "" } else { "<br/>" + (_state joinString ", ") }, _line2]
        });
        // The inputs row names who it's for.
        private _pending = missionNamespace getVariable ["ALife_adminPending", -1];
        if (_pending >= 0) then {
            (_buttons select _pending) params ["", "_label", "", "_tab"];
            (_display displayCtrl IDC_FORMLABEL) ctrlSetStructuredText parseText format ["<t font='RobotoCondensedBold'>%1</t>%2",
                _label, if (_tab == "player") then { if (isNull _t) then { "<t color='#fca5a5'>  - pick a player</t>" } else { "<t color='#8b98b3'>  ·  </t>" + ((_t getVariable ["alife_name", name _t]) call _safe) } } else { "" }];
        };
    };

    case "cancel": { if (!isNull _display) then { call _fnc_closeForm; }; };

    // A button: run it, or open the inputs row for what it needs.
    case "action": {
        if (isNull _display) exitWith {};
        (_buttons param [_arg, []]) params [["_id", ""], ["_label", ""], ["_perm", ""], ["_tab", ""], "", ["_inputs", []]];
        if (_id == "" || { !(_perm call _can) }) exitWith {};
        if (_tab == "player" && { isNull call _fnc_target }) exitWith { ["Pick a player first.", "warning"] call ALife_fnc_toast; };
        if (_inputs isEqualTo []) exitWith {
            call _fnc_closeForm;
            ["run", _arg] call ALife_fnc_admin;
        };
        // Lay the inputs out left to right: text fills what's left.
        call _fnc_closeForm;
        ALife_adminPending = _arg;
        private _widths = createHashMapFromArray [["amount", 0.07], ["account", 0.09], ["ban", 0.09], ["item", 0.15], ["licence", 0.15]];
        private _fixed = 0;
        { _fixed = _fixed + (_widths getOrDefault [_x, 0]) + 0.006; } forEach _inputs;
        private _textW = (0.52 - 0.156 - _fixed) max 0.12;
        private _x0 = 0.345;
        {
            private _c = _display displayCtrl (_inputIdc get _x);
            private _w = _widths getOrDefault [_x, _textW];
            _c ctrlSetPosition [safezoneX + safezoneW * _x0, safezoneY + safezoneH * 0.835, safezoneW * _w, safezoneH * 0.036];
            _c ctrlCommit 0;
            _c ctrlShow true;
            _c ctrlSetTooltip (switch (_x) do {
                case "message": { "The message" };
                case "reason": { "The reason (they see it, and it's logged)" };
                case "note": { "A note for the log (optional)" };
                case "amount": { "Amount" };
                case "vehclass": { "Vehicle class, e.g. C_Offroad_01_F" };
                default { "" };
            });
            _x0 = _x0 + _w + 0.006;
        } forEach _inputs;
        if (("amount" in _inputs) && { ctrlText (_display displayCtrl IDC_AMOUNT) == "" }) then { (_display displayCtrl IDC_AMOUNT) ctrlSetText "1"; };
        { (_display displayCtrl _x) ctrlShow true; } forEach [IDC_FORMBACK, IDC_FORMLABEL, IDC_CONFIRM, IDC_CANCEL];
        (_display displayCtrl IDC_CONFIRM) ctrlSetText _label;
        (_display displayCtrl IDC_CONFIRM) ctrlSetBackgroundColor ([[0.984, 0.749, 0.141, 0.85], [0.75, 0.2, 0.2, 0.9]] select (_id in ["kick", "ban"]));
        (_display displayCtrl IDC_CONFIRM) ctrlSetTextColor ([[0.06, 0.09, 0.165, 1], [1, 1, 1, 1]] select (_id in ["kick", "ban"]));
        ["select", true] call ALife_fnc_admin;
        if ((_inputs select 0) in ["message", "reason", "note", "amount", "vehclass"]) then { ctrlSetFocus (_display displayCtrl (_inputIdc get (_inputs select 0))); };
    };

    case "confirm": {
        if (isNull _display) exitWith {};
        private _i = missionNamespace getVariable ["ALife_adminPending", -1];
        if (_i < 0) exitWith {};
        ["run", _i] call ALife_fnc_admin;
    };

    // Do it (the server checks it again).
    case "run": {
        if (isNull _display) exitWith {};
        (_buttons param [_arg, []]) params [["_id", ""], ["_label", ""], ["_perm", ""], ["_tab", ""], "", ["_inputs", []]];
        if (_id == "" || { !(_perm call _can) }) exitWith {};
        private _t = call _fnc_target;
        private _reason = ctrlText (_display displayCtrl IDC_REASON);
        private _amount = floor parseNumber ctrlText (_display displayCtrl IDC_AMOUNT);
        private _needsTarget = _tab == "player";
        if (_needsTarget && { isNull _t }) exitWith { ["Pick a player first.", "warning"] call ALife_fnc_toast; };
        if (("reason" in _inputs || { "message" in _inputs }) && { _reason == "" }) exitWith {
            [["Type a reason first.", "Type the message first."] select ("message" in _inputs), "warning"] call ALife_fnc_toast;
        };
        if ("amount" in _inputs && { _amount < 1 }) exitWith { ["Enter an amount (1 or more).", "warning"] call ALife_fnc_toast; };
        // Delete vehicle: a second click within 4 s confirms.
        if (_id == "deleteVeh") then {
            private _pending = missionNamespace getVariable ["ALife_adminConfirm", []];
            if ((_pending param [0, ""]) == _id && { diag_tickTime - (_pending param [1, 0]) < 4 }) then {
                ALife_adminConfirm = [];
            } else {
                ALife_adminConfirm = [_id, diag_tickTime];
                _id = "";
                [format ["Press %1 again to confirm.", _label], "warning"] call ALife_fnc_toast;
            };
        };
        if (_id == "") exitWith {};
        if (_inputs isNotEqualTo []) then {
            call _fnc_closeForm;
            (_display displayCtrl IDC_REASON) ctrlSetText "";
        };
        private _args = switch (_id) do {
            case "ban": { [_reason, (_display displayCtrl IDC_BAN) lbValue lbCurSel (_display displayCtrl IDC_BAN)] };
            case "compensate": { [_reason, _amount, (_display displayCtrl IDC_ACCOUNT) lbData lbCurSel (_display displayCtrl IDC_ACCOUNT)] };
            case "give": { [(_display displayCtrl IDC_ITEM) lbData lbCurSel (_display displayCtrl IDC_ITEM), _amount] };
            case "giveLicence": { [(_display displayCtrl IDC_LICENCE) lbData lbCurSel (_display displayCtrl IDC_LICENCE)] };
            case "giveCash": { [_reason, _amount] };
            case "spawnVehicle": { [ctrlText (_display displayCtrl IDC_VEHCLASS)] };
            default { [_reason] };
        };
        ["exec", [_id, [objNull, _t] select _needsTarget, _args]] call ALife_fnc_admin;
        // Toggle labels.
        if (!isNull _display) then {
            {
                private _btn = _display displayCtrl (IDC_BUTTON + _forEachIndex);
                if (!isNull _btn) then { _btn ctrlSetText ([_x select 0, _x select 1] call _fnc_toggleText); };
            } forEach _buttons;
        };
    };

    case "exec": {
        _arg params [["_id", "", [""]], ["_t", objNull, [objNull]], ["_args", [], [[]]]];
        private _vehicle = if (vehicle player != player) then { vehicle player } else { cursorObject };
        if (_id in ["repair", "refuel", "deleteVeh"] && { isNull _vehicle || { !(_vehicle isKindOf "LandVehicle" || { _vehicle isKindOf "Air" } || { _vehicle isKindOf "Ship" }) } }) exitWith {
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
                [format ["Spectating %1. Phone -> Admin -> Stop spectating to come back.", name _t], "info"] call ALife_fnc_toast;
            };
            case "stopSpectate": {
                player switchCamera "INTERNAL";
                ALife_adminSpectating = false;
            };
            case "vehicles": {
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
                if (_id in ["repair", "refuel", "deleteVeh"]) then { _args = [_vehicle]; };
                [player, _id, _t, _args] remoteExecCall ["ALife_fnc_adminAction", 2];
            };
        };
    };
};
