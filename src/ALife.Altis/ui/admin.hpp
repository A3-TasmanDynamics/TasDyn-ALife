// Admin menu (phone -> Admin, or Left Shift + F1). Driven by ALife_fnc_admin;
// control IDs match the #defines there. The tab buttons, the action buttons
// and their group headings are created by ALife_fnc_admin -- only the ones
// the staff member has permission for. docs/ADMIN_MENU.md has the plan.
//
//   ADMIN . Owner                         42 online . server up 3h 12m   [x]
//   [search name / UID ]  [ Player ][ Self ][ World ]
//   [All players      v]  +-------------------------------------------+
//   PLAYERS (42)          | name . faction . rank . gang             |
//   Name    Faction  Flag | UID / health / grid / distance / state   |
//   ...                   | cash / bank / bounty / jail / licences    |
//                         | MODERATE  [Message] [Warn] [Freeze] ...  |
//                         | MOVE      [Go to] [Bring] [Spectate]     |
//                         | CARE & ECONOMY  [Heal] [Give cash] ...   |
//                         | -- the picked action's inputs ----------- |
//                         | Ban Andrew: reason and length            |
//                         | [reason..........] [1 day v] [Ban][Cancel]|

class ALife_Admin
{
    idd = 5800;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "['onLoad', _this select 0] call ALife_fnc_admin";
    onUnload = "ALife_adminOpen = false";

    class controlsBackground
    {
        class Panel: ALife_RscBackground
        {
            colorBackground[] = { 0.059, 0.09, 0.165, 0.97 };
            x = "safezoneX + safezoneW * 0.12";
            y = "safezoneY + safezoneH * 0.1";
            w = "safezoneW * 0.76";
            h = "safezoneH * 0.8";
        };
        class Accent: ALife_RscBackground
        {
            colorBackground[] = { 0.984, 0.749, 0.141, 1 };
            x = "safezoneX + safezoneW * 0.12";
            y = "safezoneY + safezoneH * 0.1";
            w = "safezoneW * 0.76";
            h = "safezoneH * 0.004";
        };
        // Behind the right-hand side: the tab's page.
        class Page: ALife_RscBackground
        {
            colorBackground[] = { 1, 1, 1, 0.03 };
            x = "safezoneX + safezoneW * 0.34";
            y = "safezoneY + safezoneH * 0.2";
            w = "safezoneW * 0.53";
            h = "safezoneH * 0.69";
        };
        // Behind the picked action's inputs.
        class FormBack: ALife_RscBackground
        {
            idc = 5830;
            colorBackground[] = { 0.984, 0.749, 0.141, 0.07 };
            x = "safezoneX + safezoneW * 0.34";
            y = "safezoneY + safezoneH * 0.79";
            w = "safezoneW * 0.53";
            h = "safezoneH * 0.1";
        };
    };

    class controls
    {
        class Title: ALife_RscStructuredText
        {
            idc = 5801;
            x = "safezoneX + safezoneW * 0.13";
            y = "safezoneY + safezoneH * 0.112";
            w = "safezoneW * 0.36";
            h = "safezoneH * 0.035";
        };
        // Players online and how long the server has been up.
        class Stats: ALife_RscStructuredText
        {
            idc = 5804;
            x = "safezoneX + safezoneW * 0.5";
            y = "safezoneY + safezoneH * 0.116";
            w = "safezoneW * 0.33";
            h = "safezoneH * 0.03";
        };
        class Close: ALife_RscButton
        {
            text = "X";
            sizeEx = 0.03;
            colorBackground[] = { 1, 1, 1, 0.06 };
            colorBackgroundActive[] = { 0.6, 0.15, 0.15, 0.8 };
            colorFocused[] = { 1, 1, 1, 0.1 };
            colorShadow[] = { 0, 0, 0, 0 };
            action = "closeDialog 0";
            x = "safezoneX + safezoneW * 0.85";
            y = "safezoneY + safezoneH * 0.112";
            w = "safezoneW * 0.02";
            h = "safezoneH * 0.035";
        };

        // ---- The player list (every tab) ------------------------------
        class Search: ALife_RscEdit
        {
            idc = 5811;
            sizeEx = 0.03;
            tooltip = "Search by name or Steam UID";
            x = "safezoneX + safezoneW * 0.13";
            y = "safezoneY + safezoneH * 0.16";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.034";
        };
        class Filter: ALife_RscCombo
        {
            idc = 5812;
            sizeEx = 0.03;
            onLBSelChanged = "['refresh'] call ALife_fnc_admin";
            x = "safezoneX + safezoneW * 0.13";
            y = "safezoneY + safezoneH * 0.2";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.032";
        };
        class PlayersLabel: ALife_RscText
        {
            idc = 5802;
            sizeEx = 0.028;
            colorText[] = { 0.545, 0.596, 0.702, 1 };
            x = "safezoneX + safezoneW * 0.13";
            y = "safezoneY + safezoneH * 0.238";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.03";
        };
        class Players: ALife_RscListNBox
        {
            idc = 5810;
            sizeEx = 0.03;
            rowHeight = 0.04;
            columns[] = { 0, 0.55, 0.8 };
            onLBSelChanged = "['select'] call ALife_fnc_admin";
            onLBDblClick = "['dblclick'] call ALife_fnc_admin";
            x = "safezoneX + safezoneW * 0.13";
            y = "safezoneY + safezoneH * 0.27";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.62";
        };

        // ---- Player tab: who they are ---------------------------------
        class Details: ALife_RscStructuredText
        {
            idc = 5803;
            x = "safezoneX + safezoneW * 0.345";
            y = "safezoneY + safezoneH * 0.205";
            w = "safezoneW * 0.52";
            h = "safezoneH * 0.2";
        };

        // ---- The picked action's inputs (placed by ALife_fnc_admin) ----
        class FormLabel: ALife_RscStructuredText
        {
            idc = 5827;
            x = "safezoneX + safezoneW * 0.345";
            y = "safezoneY + safezoneH * 0.795";
            w = "safezoneW * 0.52";
            h = "safezoneH * 0.03";
        };
        class Reason: ALife_RscEdit
        {
            idc = 5820;
            sizeEx = 0.03;
            x = "safezoneX + safezoneW * 0.345";
            y = "safezoneY + safezoneH * 0.835";
            w = "safezoneW * 0.2";
            h = "safezoneH * 0.036";
        };
        class Amount: Reason
        {
            idc = 5821;
            maxChars = 9;
            w = "safezoneW * 0.07";
        };
        class Account: ALife_RscCombo
        {
            idc = 5822;
            sizeEx = 0.03;
            x = "safezoneX + safezoneW * 0.345";
            y = "safezoneY + safezoneH * 0.835";
            w = "safezoneW * 0.09";
            h = "safezoneH * 0.036";
        };
        class BanLength: Account { idc = 5823; };
        class Item: Account { idc = 5824; w = "safezoneW * 0.15"; };
        class VehicleClass: Reason { idc = 5825; text = "C_Offroad_01_F"; };
        class Licence: Account { idc = 5826; w = "safezoneW * 0.15"; };
        class Confirm: ALife_RscButton
        {
            idc = 5828;
            sizeEx = 0.03;
            colorBackground[] = { 0.984, 0.749, 0.141, 0.85 };
            colorBackgroundActive[] = { 1, 0.82, 0.3, 1 };
            colorFocused[] = { 0.984, 0.749, 0.141, 0.85 };
            colorText[] = { 0.06, 0.09, 0.165, 1 };
            action = "['confirm'] call ALife_fnc_admin";
            x = "safezoneX + safezoneW * 0.7";
            y = "safezoneY + safezoneH * 0.835";
            w = "safezoneW * 0.09";
            h = "safezoneH * 0.036";
        };
        class Cancel: ALife_RscButton
        {
            idc = 5829;
            text = "Cancel";
            sizeEx = 0.03;
            colorBackground[] = { 1, 1, 1, 0.08 };
            action = "['cancel'] call ALife_fnc_admin";
            x = "safezoneX + safezoneW * 0.8";
            y = "safezoneY + safezoneH * 0.835";
            w = "safezoneW * 0.06";
            h = "safezoneH * 0.036";
        };
    };
};
