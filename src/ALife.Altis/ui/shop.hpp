// Shop window (markets, traders, e.g. Medical Supplies or the Resource
// Trader). Driven by ALife_fnc_shop; control IDs match the #defines in
// functions\client\fn_shop.sqf.
//
//   RESOURCE TRADER: SELL                        Bank $750   Cash $120
//   [Search........]
//   Item                       Weight   Price      You have   Legal
//   [icon] Copper Ore          4        $750       x12        Legal
//   [icon] Lockpick            1        $150       x0         Illegal
//   <description of the selected item>
//   Carrying 18 / 24
//   Qty [1]  [Pay cash]  [Pay bank]                              [Close]
//
// The list's columns (fractions of its width) and the header labels above
// it line up: Item 0, Weight 0.52, Price 0.62, You have 0.78, Legal 0.88.

class ALife_Shop
{
    idd = 5100;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "['onLoad', _this select 0] call ALife_fnc_shop";

    class controlsBackground
    {
        class Panel: ALife_RscBackground
        {
            colorBackground[] = { 0.059, 0.09, 0.165, 0.97 };
            x = "safezoneX + safezoneW * 0.29";
            y = "safezoneY + safezoneH * 0.22";
            w = "safezoneW * 0.42";
            h = "safezoneH * 0.565";
        };
        class Accent: ALife_RscBackground
        {
            colorBackground[] = { 0.96, 0.62, 0.04, 1 };
            x = "safezoneX + safezoneW * 0.29";
            y = "safezoneY + safezoneH * 0.22";
            w = "safezoneW * 0.42";
            h = "safezoneH * 0.004";
        };
        // The band behind the column headers.
        class HeaderBand: ALife_RscBackground
        {
            colorBackground[] = { 1, 1, 1, 0.06 };
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.333";
            w = "safezoneW * 0.40";
            h = "safezoneH * 0.03";
        };
        // The footer band behind the carry line and the buttons.
        class FooterBand: ALife_RscBackground
        {
            colorBackground[] = { 0, 0, 0, 0.25 };
            x = "safezoneX + safezoneW * 0.29";
            y = "safezoneY + safezoneH * 0.705";
            w = "safezoneW * 0.42";
            h = "safezoneH * 0.08";
        };
    };

    class controls
    {
        class Title: ALife_RscText
        {
            idc = 5101;
            font = "RobotoCondensedBold";
            sizeEx = 0.042;
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.235";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.04";
        };
        class Balance: ALife_RscStructuredText
        {
            idc = 5102;
            size = 0.03;
            x = "safezoneX + safezoneW * 0.5";
            y = "safezoneY + safezoneH * 0.242";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.03";
        };
        class SearchLabel: ALife_RscText
        {
            text = "Search";
            sizeEx = 0.03;
            colorText[] = { 0.545, 0.596, 0.702, 1 };
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.287";
            w = "safezoneW * 0.035";
            h = "safezoneH * 0.035";
        };
        class Search: ALife_RscEdit
        {
            idc = 5104;
            text = "";
            maxChars = 24;
            sizeEx = 0.032;
            onKeyUp = "['fill'] call ALife_fnc_shop";
            tooltip = "Type to filter the list";
            x = "safezoneX + safezoneW * 0.337";
            y = "safezoneY + safezoneH * 0.287";
            w = "safezoneW * 0.14";
            h = "safezoneH * 0.035";
        };

        // Column headers, over the list's columns.
        class HeadItem: ALife_RscText
        {
            text = "Item";
            font = "RobotoCondensedBold";
            sizeEx = 0.028;
            colorText[] = { 0.545, 0.596, 0.702, 1 };
            x = "safezoneX + safezoneW * (0.30 + 0.40 * 0.06)";
            y = "safezoneY + safezoneH * 0.333";
            w = "safezoneW * 0.08";
            h = "safezoneH * 0.03";
        };
        class HeadWeight: HeadItem
        {
            text = "Weight";
            x = "safezoneX + safezoneW * (0.30 + 0.40 * 0.52)";
            w = "safezoneW * 0.04";
        };
        class HeadPrice: HeadItem
        {
            idc = 5107; // "Price" or "Pays" (a trader)
            text = "Price";
            x = "safezoneX + safezoneW * (0.30 + 0.40 * 0.62)";
            w = "safezoneW * 0.06";
        };
        class HeadHave: HeadItem
        {
            text = "You have";
            x = "safezoneX + safezoneW * (0.30 + 0.40 * 0.78)";
            w = "safezoneW * 0.04";
        };
        class HeadLegal: HeadItem
        {
            text = "Legal";
            x = "safezoneX + safezoneW * (0.30 + 0.40 * 0.88)";
            w = "safezoneW * 0.04";
        };

        class List: ALife_RscListNBox
        {
            idc = 5110;
            sizeEx = 0.032;
            rowHeight = 0.05;
            columns[] = { 0, 0.52, 0.62, 0.78, 0.88 };
            onLBSelChanged = "['select'] call ALife_fnc_shop";
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.366";
            w = "safezoneW * 0.40";
            h = "safezoneH * 0.265";
        };
        class Description: ALife_RscStructuredText
        {
            idc = 5103;
            size = 0.029;
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.64";
            w = "safezoneW * 0.40";
            h = "safezoneH * 0.06";
        };

        // Footer: how much you're carrying, quantity, buy / sell, close.
        class Carry: ALife_RscStructuredText
        {
            idc = 5106;
            size = 0.028;
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.71";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.028";
        };
        class QtyLabel: ALife_RscText
        {
            text = "Qty";
            sizeEx = 0.032;
            colorText[] = { 0.75, 0.78, 0.82, 1 };
            x = "safezoneX + safezoneW * 0.30";
            y = "safezoneY + safezoneH * 0.738";
            w = "safezoneW * 0.02";
            h = "safezoneH * 0.038";
        };
        class Qty: ALife_RscEdit
        {
            idc = 5120;
            text = "1";
            maxChars = 3;
            sizeEx = 0.034;
            x = "safezoneX + safezoneW * 0.322";
            y = "safezoneY + safezoneH * 0.738";
            w = "safezoneW * 0.032";
            h = "safezoneH * 0.038";
        };
        class PayCash: ALife_RscButton
        {
            idc = 5130;
            text = "Pay cash";
            sizeEx = 0.032;
            colorBackground[] = { 1, 1, 1, 0.12 };
            colorBackgroundActive[] = { 1, 1, 1, 0.22 };
            colorFocused[] = { 1, 1, 1, 0.16 };
            action = "['buy', 'cash'] call ALife_fnc_shop";
            x = "safezoneX + safezoneW * 0.362";
            y = "safezoneY + safezoneH * 0.738";
            w = "safezoneW * 0.08";
            h = "safezoneH * 0.038";
        };
        class PayBank: ALife_RscButton
        {
            idc = 5131;
            text = "Pay bank";
            font = "RobotoCondensedBold";
            sizeEx = 0.032;
            colorBackground[] = { 0.96, 0.62, 0.04, 1 };
            colorBackgroundActive[] = { 1, 0.72, 0.2, 1 };
            colorFocused[] = { 1, 0.72, 0.2, 1 };
            colorText[] = { 0.118, 0.071, 0, 1 };
            action = "['buy', 'bank'] call ALife_fnc_shop";
            x = "safezoneX + safezoneW * 0.447";
            y = "safezoneY + safezoneH * 0.738";
            w = "safezoneW * 0.08";
            h = "safezoneH * 0.038";
        };
        class Close: ALife_RscButton
        {
            text = "Close";
            sizeEx = 0.032;
            colorBackground[] = { 0, 0, 0, 0 };
            colorBackgroundActive[] = { 1, 1, 1, 0.1 };
            colorFocused[] = { 0, 0, 0, 0 };
            colorText[] = { 0.75, 0.78, 0.82, 1 };
            action = "closeDialog 0";
            x = "safezoneX + safezoneW * 0.64";
            y = "safezoneY + safezoneH * 0.738";
            w = "safezoneW * 0.06";
            h = "safezoneH * 0.038";
        };
    };
};
