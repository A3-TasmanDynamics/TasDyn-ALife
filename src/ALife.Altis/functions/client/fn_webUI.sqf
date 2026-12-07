/*
    ALife_fnc_webUI (client)

    A web page in the game: the ALife_WebUI dialog's browser control
    (ui\webui.hpp) showing ui\web\<page>.html, one self-contained file built
    from src\ui-web (npm run build). The page and the game talk in JSON:

      page -> game: alert("alife:{...}") -- the control's JSDialog event; the
                    alert is answered at once, then the message goes to the
                    page's handler as [type, hashmap]. Two are handled here:
                    "ready" (the page is listening: what was sent before is
                    delivered now) and "close".
      game -> page: ExecJS "window.alife.receive(<toJSON of a hashmap>)".

    Only one page is open at a time. Pages never act on their own: they ask
    the game, which asks the server, which checks everything again.

    Modes:
        ["open", [page, handler]]  - open ui\web\<page>.html; handler: CODE, called with
                                     [type, hashmap] for each message from the page
        ["send", [type, pairs]]    - send the page { type, ...pairs } (pairs: [[key, value], ...]),
                                     or ["send", hashmap] with its own "type"
        ["isOpen", page]           - BOOL: that page is showing
        ["close"]                  - close it
        ["message", text]          - (the JSDialog event) a message from the page
        ["unload"]                 - (the dialog's onUnload) forget it
*/

#define IDD_WEB 6200
#define IDC_BROWSER 6201

params [["_mode", "", [""]], ["_arg", []]];

private _browser = { (findDisplay IDD_WEB) displayCtrl IDC_BROWSER };

switch (_mode) do {
    case "open": {
        _arg params [["_page", "", [""]], ["_handler", {}, [{}]]];
        if (_page == "" || { (_page find "\") >= 0 } || { (_page find "/") >= 0 } || { (_page find ".") >= 0 }) exitWith {};
        private _html = loadFile format ["ui\web\%1.html", _page];
        if (_html == "") exitWith {
            diag_log format ["[ALife][webUI] ui\web\%1.html is missing (npm run build in src\ui-web)", _page];
            ["That screen isn't available.", "warning"] call ALife_fnc_toast;
        };
        if (dialog) then { closeDialog 0; };
        ALife_webPage = _page;
        ALife_webHandler = _handler;
        ALife_webReady = false;
        ALife_webQueue = [];
        createDialog "ALife_WebUI";
        private _ctrl = call _browser;
        if (isNull _ctrl) exitWith { diag_log "[ALife][webUI] the dialog didn't open"; };
        _ctrl ctrlAddEventHandler ["JSDialog", {
            // [control, ..., text]: the message is the string among the arguments.
            private _ctrl = _this param [0, controlNull];
            private _text = ((_this select [1]) select { _x isEqualType "" }) param [0, ""];
            _ctrl ctrlWebBrowserAction ["JSDialogResponse", true]; // never leave the page waiting
            if ((_text select [0, 6]) != "alife:") exitWith {
                diag_log format ["[ALife][webUI] an alert that isn't a message: %1", _this];
            };
            ["message", _text select [6]] call ALife_fnc_webUI;
            true
        }];
        _ctrl ctrlWebBrowserAction ["OpenDataAsURL", _html];
        // The page says "ready" once it's loaded; if it never does, say so (once) in the log.
        [_page] spawn {
            params ["_page"];
            uiSleep 10;
            if (!isNull findDisplay IDD_WEB && { ALife_webPage == _page } && { !ALife_webReady }) then {
                diag_log format ["[ALife][webUI] %1: no 'ready' from the page after 10 s (JSDialog not reaching SQF?)", _page];
            };
        };
    };

    case "message": {
        private _msg = fromJSON _arg;
        if !(_msg isEqualType createHashMap) exitWith {};
        private _type = _msg getOrDefault ["type", ""];
        if !(_type isEqualType "") exitWith {};
        switch (_type) do {
            case "ready": {
                ALife_webReady = true;
                private _queue = missionNamespace getVariable ["ALife_webQueue", []];
                ALife_webQueue = [];
                { ["send", _x] call ALife_fnc_webUI; } forEach _queue;
                ["ready", _msg] call (missionNamespace getVariable ["ALife_webHandler", {}]);
            };
            // Closed from its own event handler: wait a frame first.
            case "close": { [] spawn { closeDialog 0; }; };
            default { [_type, _msg] call (missionNamespace getVariable ["ALife_webHandler", {}]); };
        };
    };

    case "send": {
        private _msg = if (_arg isEqualType createHashMap) then { _arg } else {
            _arg params [["_type", "", [""]], ["_pairs", [], [[]]]];
            private _m = createHashMapFromArray _pairs;
            _m set ["type", _type];
            _m
        };
        if (isNull findDisplay IDD_WEB) exitWith {};
        if !(missionNamespace getVariable ["ALife_webReady", false]) exitWith { ALife_webQueue pushBack _msg; };
        (call _browser) ctrlWebBrowserAction ["ExecJS", "window.alife&&window.alife.receive(" + toJSON _msg + ")"];
    };

    case "isOpen": {
        !isNull findDisplay IDD_WEB && { (missionNamespace getVariable ["ALife_webPage", ""]) == _arg }
    };

    case "close": {
        if (!isNull findDisplay IDD_WEB) then { (findDisplay IDD_WEB) closeDisplay 2; };
    };

    case "unload": {
        ["closed", createHashMap] call (missionNamespace getVariable ["ALife_webHandler", {}]);
        ALife_webPage = "";
        ALife_webHandler = {};
        ALife_webReady = false;
        ALife_webQueue = [];
    };
};
