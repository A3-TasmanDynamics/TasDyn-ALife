/*
    ALife_fnc_shop (client)

    A market window (ui\shop.hpp) for one CfgShops placement of a
    VirtualShops shop. Shows each item it sells (items[]) at its current
    market price (ALife_fnc_marketPrice,
    re-read on every refresh, e.g. after a purchase) and how many you have; Pay cash / Pay bank ask the server to buy
    (ALife_fnc_shopBuy), which checks everything again and answers with a
    notice and fresh phone data (refreshing this window).

    A trader (a shop with buys[] and no items[]) opens the other way
    round: what it buys, at the market's sell price
    (ALife_fnc_marketPrice [class, true]), and Sell / Sell all
    (ALife_fnc_shopSell; paid in cash). A shop with both (the Resource
    Trader) opens whichever way you picked in its Windows menu.

    Columns: Item (with its icon), Weight, Price (what it pays, at a
    trader), You have, Legal (CfgItems illegal = 1: "Illegal", in red). The
    search box filters by name; the footer shows how much you carry of how
    much you can (ALife_fnc_carryWeight: backpack and Strong Back included).

    Modes:
        ["open", shopClass(, "buy" | "sell")]
        ["onLoad", display]
        ["fill"]            - (re)build the rows, matching the search box
        ["refresh"]
        ["select"]          - show the selected item's description
        ["buy", "cash"|"bank"]  - a trader: "cash" = Sell (the quantity), "bank" = Sell all
*/

#define IDD_SHOP     5100
#define IDC_TITLE    5101
#define IDC_BALANCE  5102
#define IDC_DESC     5103
#define IDC_SEARCH   5104
#define IDC_CARRY    5106
#define IDC_HEADPRICE 5107
#define IDC_LIST     5110
#define IDC_QTY      5120

params ["_mode", ["_arg", ""]];

private _display = findDisplay IDD_SHOP;
private _shop = missionNamespace getVariable ["ALife_shopClass", ""];
private _cfg = ([_shop] call ALife_fnc_shopInfo) param [2, configNull]; // the VirtualShops shop
private _data = missionNamespace getVariable ["ALife_phone", createHashMap];
private _hasItems = getArray (_cfg >> "items") isNotEqualTo [];
// Police / EMS shops: fixed prices (the dynamic market is for civilians).
private _fixed = getText (_cfg >> "side") != "civ";
private _hasBuys = getArray (_cfg >> "buys") isNotEqualTo [];
// Selling to the shop: a trader (buys only), or a shop that does both
// opened with "sell".
private _selling = _hasBuys && { !_hasItems || { missionNamespace getVariable ["ALife_shopSelling", false] } };
private _fnc_money = { "$" + ([_this] call BIS_fnc_numberText) };
// What this player lacks for a shop / entry config ("" = nothing).
private _fnc_missing = {
    private _level = _data getOrDefault [(_data getOrDefault ["faction", "civ"]) + "Level", 0]; // copLevel / medicLevel; civs have none
    [_this, _data getOrDefault ["licences", []], _level] call ALife_fnc_shopAccess
};

switch (_mode) do {
    case "open": {
        private _info = [_arg] call ALife_fnc_shopInfo;
        if (!isNull _display || { _info isEqualTo [] } || { (_info select 0) != "market" }) exitWith {};
        private _missing = (_info select 2) call _fnc_missing;
        if (_missing != "") exitWith { [format ["%1 needed to use this shop.", _missing], "warning"] call ALife_fnc_toast; };
        ALife_shopClass = _arg;
        ALife_shopSelling = (_this param [2, ""]) == "sell";
        createDialog "ALife_Shop";
        [player] remoteExec ["ALife_fnc_requestPhoneData", 2];
    };

    case "onLoad": {
        _display = _arg;
        (_display displayCtrl IDC_TITLE) ctrlSetText toUpper (getText (_cfg >> "name") + (if (_hasItems && { _hasBuys }) then { [": BUY", ": SELL"] select _selling } else { "" }));
        if (_selling) then {
            (_display displayCtrl 5130) ctrlSetText "Sell";
            (_display displayCtrl 5131) ctrlSetText "Sell all";
            (_display displayCtrl IDC_HEADPRICE) ctrlSetText "Pays";
        };
        ["fill"] call ALife_fnc_shop;
        [] spawn { ["refresh"] call ALife_fnc_shop; }; // after the dialog has finished opening
    };

    case "fill": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _search = toLower ctrlText (_display displayCtrl IDC_SEARCH);
        private _keep = if (lnbCurSelRow _list >= 0) then { _list lnbData [lnbCurSelRow _list, 0] } else { "" };
        private _owned = createHashMapFromArray ((_data getOrDefault ["items", []]) select { _x isEqualTypeParams ["", 0] });
        lnbClear _list;
        {
            private _class = _x;
            private _item = missionConfigFile >> "CfgItems" >> _class;
            private _name = getText (_item >> "displayName");
            if (_search == "" || { (toLower _name) find _search >= 0 }) then {
                private _illegal = getNumber (_item >> "illegal") == 1;
                private _row = _list lnbAddRow [
                    _name,
                    str getNumber (_item >> "weight"),
                    ([_class, _selling, _fixed] call ALife_fnc_marketPrice) call _fnc_money,
                    format ["x%1", _owned getOrDefault [_class, 0]],
                    ["Legal", "Illegal"] select _illegal
                ];
                _list lnbSetData [[_row, 0], _class];
                _list lnbSetPicture [[_row, 0], getText (_item >> "icon")];
                _list lnbSetColor [[_row, 1], [0.75, 0.78, 0.82, 1]];
                _list lnbSetColor [[_row, 4], [[0.29, 0.87, 0.5, 1], [0.97, 0.44, 0.41, 1]] select _illegal];
                // Locked for you (licence / rank): greyed out.
                if (((missionConfigFile >> "CfgMarket" >> _class) call _fnc_missing) != "") then {
                    { _list lnbSetColor [[_row, _x], [1, 1, 1, 0.4]]; } forEach [0, 2, 3];
                };
                if (_class == _keep) then { _list lnbSetCurSelRow _row; };
            };
        } forEach (getArray (_cfg >> (["items", "buys"] select _selling)) select { isClass (missionConfigFile >> "CfgMarket" >> _x) });
        if (lnbCurSelRow _list < 0 && { (lnbSize _list) select 0 > 0 }) then { _list lnbSetCurSelRow 0; };
        if ((lnbSize _list) select 0 == 0) then {
            (_display displayCtrl IDC_DESC) ctrlSetStructuredText parseText "<t size='0.95' color='#8b98b3'>Nothing matches your search.</t>";
        };
    };

    case "refresh": {
        if (isNull _display) exitWith {};
        (_display displayCtrl IDC_BALANCE) ctrlSetStructuredText parseText format [
            "<t align='right'><t color='#8b98b3'>Bank </t><t font='RobotoCondensedBold'>%1</t><t color='#8b98b3'>   Cash </t><t font='RobotoCondensedBold'>%2</t></t>",
            (_data getOrDefault ["bank", 0]) call _fnc_money, (_data getOrDefault ["cash", 0]) call _fnc_money];

        private _items = (_data getOrDefault ["items", []]) select { _x isEqualTypeParams ["", 0] };
        private _owned = createHashMapFromArray _items;
        private _list = _display displayCtrl IDC_LIST;
        for "_row" from 0 to ((lnbSize _list) select 0) - 1 do {
            private _class = _list lnbData [_row, 0];
            _list lnbSetText [[_row, 2], ([_class, _selling, _fixed] call ALife_fnc_marketPrice) call _fnc_money]; // prices move (civilian shops)
            _list lnbSetText [[_row, 3], format ["x%1", _owned getOrDefault [_class, 0]]];
        };
        // How much you carry, of how much you can (backpack, Strong Back).
        private _carried = [_items] call ALife_fnc_itemsWeight;
        private _limit = [_data getOrDefault ["perks", []], player] call ALife_fnc_carryWeight;
        (_display displayCtrl IDC_CARRY) ctrlSetStructuredText parseText format [
            "<t color='#8b98b3'>Carrying </t><t font='RobotoCondensedBold' color='%3'>%1</t><t color='#8b98b3'> / %2</t>",
            _carried, _limit, ["#ffffff", "#fbbf24"] select (_carried >= _limit)];
        ["select"] call ALife_fnc_shop;
    };

    case "select": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        if (_row < 0) exitWith {};
        private _class = _list lnbData [_row, 0];
        private _missing = (missionConfigFile >> "CfgMarket" >> _class) call _fnc_missing;
        private _item = missionConfigFile >> "CfgItems" >> _class;
        (_display displayCtrl IDC_DESC) ctrlSetStructuredText parseText format [
            "<t size='0.95' color='#8b98b3'>%1</t>%2%3", getText (_item >> "description"),
            ["", "<br/><t size='0.95' color='#f87168'>Illegal to carry.</t>"] select (getNumber (_item >> "illegal") == 1),
            ["", format ["<br/><t size='0.95' color='#fbbf24'>%1 needed.</t>", _missing]] select (_missing != "")];
    };

    case "buy": {
        if (isNull _display) exitWith {};
        private _list = _display displayCtrl IDC_LIST;
        private _row = lnbCurSelRow _list;
        private _qty = floor parseNumber ctrlText (_display displayCtrl IDC_QTY);
        if (_row < 0) exitWith { ["Pick an item first.", "warning"] call ALife_fnc_toast; };
        if (_selling) exitWith {
            private _class = _list lnbData [_row, 0];
            private _owned = (createHashMapFromArray ((_data getOrDefault ["items", []]) select { _x isEqualTypeParams ["", 0] })) getOrDefault [_class, 0];
            if (_arg == "bank") then { _qty = _owned; }; // Sell all
            if (_owned < 1) exitWith { [format ["You don't have any %1.", getText (missionConfigFile >> "CfgItems" >> _class >> "displayName")], "warning"] call ALife_fnc_toast; };
            if (_qty < 1) exitWith { ["Enter how many to sell.", "warning"] call ALife_fnc_toast; };
            [player, _shop, _class, _qty min _owned] remoteExec ["ALife_fnc_shopSell", 2];
        };
        if (_qty < 1 || { _qty > 20 }) exitWith { ["Buy between 1 and 20 at a time.", "warning"] call ALife_fnc_toast; };
        [player, _shop, _list lnbData [_row, 0], _qty, _arg] remoteExec ["ALife_fnc_shopBuy", 2];
    };
};
