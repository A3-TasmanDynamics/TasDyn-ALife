// The admin panel (Left Shift + F1, or phone -> Admin): a panel on the
// right of the screen. Driven by ALife_fnc_adminPanel, which sizes and
// places everything in 1080p pixels (so it looks the same at any
// resolution) and creates the rows inside the List group: a star
// (favourite), the name, and a chevron on the ones that open to show their
// inputs. Images: ui\admin\*.paa (tools/phone_icons/make_admin.py).
//
//   +------------------------------+
//   |  Admin Menu              [x] |
//   |  [ search...             Q ] |
//   |  FAVOURITES                  |
//   |  ( * God Mode           On ) |
//   |  SELF                        |
//   |  ( * Map Teleport          ) |
//   |  PLAYERS                     |
//   |  ( * Ban                  ^ ) |
//   |  |  Target (Required)      | |
//   |  |  [ Select target   v ]  | |
//   |  |  Reason (Required)      | |
//   |  |  [                  ]   | |
//   |  (          [ Ban ]       ) |
//   |  ...                         |
//   +------------------------------+

class ALife_AP_Picture: ALife_RscPicture
{
    style = 48; // ST_PICTURE: stretched to the control (the images are drawn for that)
};
class ALife_AP_Text: ALife_RscText
{
    font = "PuristaLight";
    sizeEx = 0.03;
    shadow = 0;
};
// A row: the whole row is the button; the name is its text.
class ALife_AP_RowButton: ALife_RscButton
{
    style = 0; // ST_LEFT
    font = "PuristaLight";
    sizeEx = 0.03;
    colorBackground[] = { 0, 0, 0, 0 };
    colorBackgroundActive[] = { 1, 1, 1, 0.06 };
    colorBackgroundDisabled[] = { 0, 0, 0, 0 };
    colorFocused[] = { 0, 0, 0, 0 };
    colorShadow[] = { 0, 0, 0, 0 };
    colorBorder[] = { 0, 0, 0, 0 };
    offsetPressedX = 0; offsetPressedY = 0;
};
// An action button in the player window (text centred, on a chip image).
class ALife_AP_Chip: ALife_AP_RowButton
{
    style = 2; // ST_CENTER
};
// The action button at the bottom of an open row.
class ALife_AP_Button: ALife_AP_RowButton
{
    style = 2; // ST_CENTER
    font = "PuristaMedium";
    colorText[] = { 0.051, 0.082, 0.157, 1 };
    colorBackgroundActive[] = { 0, 0, 0, 0.08 };
};
// Inputs sit on a white rounded field (ALife_AP_Picture behind them).
class ALife_AP_Edit: ALife_RscEdit
{
    font = "PuristaLight";
    colorBackground[] = { 0, 0, 0, 0 };
    colorText[] = { 0.051, 0.082, 0.157, 1 };
    colorSelection[] = { 0.2, 0.35, 0.7, 1 };
};
class ALife_AP_Code: ALife_AP_Edit
{
    style = 16; // ST_MULTI
    maxChars = 4000;
};
class ALife_AP_Combo: ALife_RscCombo
{
    font = "PuristaLight";
    colorBackground[] = { 1, 1, 1, 1 };
    colorText[] = { 0.051, 0.082, 0.157, 1 };
    colorSelect[] = { 1, 1, 1, 1 };
    colorSelectBackground[] = { 0.051, 0.082, 0.157, 1 };
    colorActive[] = { 0.2, 0.35, 0.7, 1 };
    colorTextRight[] = { 0.4, 0.45, 0.55, 1 };
    colorSelectRight[] = { 1, 1, 1, 1 };
    colorSelect2Right[] = { 1, 1, 1, 1 };
    colorScrollbar[] = { 0.051, 0.082, 0.157, 1 };
    arrowEmpty = "\A3\ui_f\data\GUI\RscCommon\rsccombo\arrow_combo_ca.paa";
    arrowFull = "\A3\ui_f\data\GUI\RscCommon\rsccombo\arrow_combo_active_ca.paa";
    wholeHeight = 0.35;
};

class ALife_AdminPanel
{
    idd = 6200;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "['onLoad', _this select 0] call ALife_fnc_adminPanel";
    onUnload = "ALife_adminPanelOpen = false";

    class controlsBackground
    {
        class Fill: ALife_AP_Picture
        {
            idc = 6201;
            text = "ui\admin\panel_fill_ca.paa";
            colorText[] = { 0.051, 0.082, 0.157, 0.96 };
        };
        class Line: ALife_AP_Picture
        {
            idc = 6202;
            text = "ui\admin\panel_line_ca.paa";
            colorText[] = { 1, 1, 1, 0.9 };
        };
        class SearchField: ALife_AP_Picture
        {
            idc = 6205;
            text = "ui\admin\search_ca.paa";
            colorText[] = { 1, 1, 1, 0.1 };
        };
        class SearchIcon: ALife_AP_Picture
        {
            idc = 6206;
            text = "ui\admin\search_icon_ca.paa";
            colorText[] = { 1, 1, 1, 0.6 };
        };
        // Shown while the search box is empty (the box is see-through).
        class SearchHint: ALife_AP_Text
        {
            idc = 6208;
            text = "Search...";
            colorText[] = { 1, 1, 1, 0.4 };
        };
    };

    class controls
    {
        class Title: ALife_AP_Text
        {
            idc = 6203;
            font = "PuristaMedium";
            text = "Admin Menu";
        };
        class Close: ALife_RscActivePicture
        {
            idc = 6204;
            text = "ui\admin\close_ca.paa";
            tooltip = "Close (Left Shift + F1)";
            action = "closeDialog 0";
        };
        class Search: ALife_AP_Edit
        {
            idc = 6207;
            colorText[] = { 1, 1, 1, 1 };
            colorSelection[] = { 1, 1, 1, 0.3 };
            tooltip = "Search";
        };
        // The rows (created by ALife_fnc_adminPanel).
        class List: ALife_RscControlsGroup
        {
            idc = 6210;
        };
    };
};
