// The player window (admin panel -> Players). Uses the panel's classes
// (ALife_AP_*: ui\adminPanel.hpp, included before this). Driven by ALife_fnc_admin,
// which sizes and places everything in 1080p pixels (like the admin panel,
// ui\adminPanel.hpp, whose look it shares) and creates the action buttons
// for the staff member's permissions. Control IDs match the #defines there.
//
//   Players                                 42 online . server up 3h 12m  [x]
//   ( search name / UID        Q )  +-----------------------------------------+
//   [ Everyone               v ]    | name . faction . rank . gang            |
//   PLAYERS (42)                    | UID / health / grid / distance / state  |
//   +---------------------------+   | cash / bank / bounty / jail / licences  |
//   | Name           Faction  * |   +-----------------------------------------+
//   | ...                       |   MODERATE  ( Message )( Warn )( Freeze )...
//   |                           |   MOVE      ( Go to )( Bring )( Spectate )...
//   |                           |   +-- the picked action's inputs ---------+
//   +---------------------------+   +-----------------------------------------+

class ALife_Admin
{
    idd = 5800;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "['onLoad', _this select 0] call ALife_fnc_admin";
    onUnload = "ALife_adminOpen = false";

    class controlsBackground
    {
        class Fill: ALife_AP_Picture
        {
            idc = 5806;
            text = "ui\admin\window_fill_ca.paa";
            colorText[] = { 0.051, 0.082, 0.157, 0.97 };
        };
        class Line: ALife_AP_Picture
        {
            idc = 5807;
            text = "ui\admin\window_line_ca.paa";
            colorText[] = { 1, 1, 1, 0.9 };
        };
        class SearchField: ALife_AP_Picture
        {
            idc = 5813;
            text = "ui\admin\search_ca.paa";
            colorText[] = { 1, 1, 1, 0.1 };
        };
        class SearchIcon: ALife_AP_Picture
        {
            idc = 5814;
            text = "ui\admin\search_icon_ca.paa";
            colorText[] = { 1, 1, 1, 0.6 };
        };
        class SearchHint: ALife_AP_Text
        {
            idc = 5815;
            text = "Search name or Steam UID...";
            colorText[] = { 1, 1, 1, 0.4 };
        };
        class FilterField: ALife_AP_Picture
        {
            idc = 5816;
            text = "ui\admin\field_ca.paa";
        };
        class ListLine: ALife_AP_Picture
        {
            idc = 5817;
            text = "ui\admin\list_line_ca.paa";
            colorText[] = { 1, 1, 1, 0.35 };
        };
        class Card: ALife_AP_Picture
        {
            idc = 5818;
            text = "ui\admin\card_ca.paa";
            colorText[] = { 1, 1, 1, 0.05 };
        };
        // Behind the picked action's inputs.
        class FormBack: ALife_AP_Picture
        {
            idc = 5830;
            text = "ui\admin\form_ca.paa";
            colorText[] = { 0.984, 0.749, 0.141, 0.1 };
        };
        // White fields behind the inputs (placed with them).
        class FieldBack0: ALife_AP_Picture
        {
            idc = 5840;
            text = "ui\admin\field_ca.paa";
        };
        class FieldBack1: FieldBack0 { idc = 5841; };
        class FieldBack2: FieldBack0 { idc = 5842; };
        class FieldBack3: FieldBack0 { idc = 5843; };
        class ConfirmFill: ALife_AP_Picture
        {
            idc = 5831;
            text = "ui\admin\chip_fill_ca.paa";
        };
        class CancelLine: ALife_AP_Picture
        {
            idc = 5832;
            text = "ui\admin\chip_line_ca.paa";
            colorText[] = { 1, 1, 1, 0.6 };
        };
    };

    class controls
    {
        class Title: ALife_AP_Text
        {
            idc = 5801;
            font = "PuristaMedium";
            text = "Players";
        };
        // Players online and how long the server has been up.
        class Stats: ALife_RscStructuredText
        {
            idc = 5804;
            class Attributes
            {
                font = "PuristaLight";
                color = "#FFFFFF";
                align = "right";
                shadow = 0;
            };
        };
        class Close: ALife_RscActivePicture
        {
            idc = 5805;
            text = "ui\admin\close_ca.paa";
            tooltip = "Close";
            action = "closeDialog 0";
        };

        // ---- The player list ------------------------------------------
        class Search: ALife_AP_Edit
        {
            idc = 5811;
            colorText[] = { 1, 1, 1, 1 };
            colorSelection[] = { 1, 1, 1, 0.3 };
        };
        class Filter: ALife_AP_Combo
        {
            idc = 5812;
            onLBSelChanged = "['refresh'] call ALife_fnc_admin";
        };
        class PlayersLabel: ALife_AP_Text
        {
            idc = 5802;
            font = "PuristaMedium";
            colorText[] = { 0.6, 0.66, 0.78, 1 };
        };
        class Players: ALife_RscListNBox
        {
            idc = 5810;
            font = "PuristaLight";
            sizeEx = 0.032;
            rowHeight = 0.045;
            columns[] = { 0.02, 0.58, 0.8 };
            colorBackground[] = { 0, 0, 0, 0 };
            colorSelect[] = { 0.051, 0.082, 0.157, 1 };
            colorSelect2[] = { 0.051, 0.082, 0.157, 1 };
            colorSelectBackground[] = { 1, 1, 1, 0.9 };
            colorSelectBackground2[] = { 1, 1, 1, 0.75 };
            onLBSelChanged = "['select'] call ALife_fnc_admin";
            onLBDblClick = "['dblclick'] call ALife_fnc_admin";
        };

        // ---- Who they are -----------------------------------------------
        class Details: ALife_RscStructuredText
        {
            idc = 5803;
            class Attributes
            {
                font = "PuristaLight";
                color = "#FFFFFF";
                align = "left";
                shadow = 0;
            };
        };

        // ---- The picked action's inputs (placed by ALife_fnc_admin) ----
        class FormLabel: ALife_RscStructuredText
        {
            idc = 5827;
            class Attributes
            {
                font = "PuristaLight";
                color = "#FFFFFF";
                align = "left";
                shadow = 0;
            };
        };
        class Reason: ALife_AP_Edit { idc = 5820; };
        class Amount: ALife_AP_Edit { idc = 5821; maxChars = 9; };
        class Account: ALife_AP_Combo { idc = 5822; };
        class BanLength: ALife_AP_Combo { idc = 5823; };
        class Item: ALife_AP_Combo { idc = 5824; };
        class Licence: ALife_AP_Combo { idc = 5826; };
        class Confirm: ALife_AP_Button
        {
            idc = 5828;
            action = "['confirm'] call ALife_fnc_admin";
        };
        class Cancel: ALife_AP_RowButton
        {
            idc = 5829;
            style = 2;
            text = "Cancel";
            action = "['cancel'] call ALife_fnc_admin";
        };
    };
};
