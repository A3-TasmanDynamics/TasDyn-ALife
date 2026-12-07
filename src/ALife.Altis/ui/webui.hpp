// A web page in the game (ALife_fnc_webUI): one browser control
// (CT_WEBBROWSER, type 106 -- the game's own RscWebBrowser) showing a page
// built from src\ui-web into ui\web\<page>.html. The page draws its own
// panel; this only places it on the screen.
//
// Inheriting the engine's RscWebBrowser doesn't work in this mission's
// config (see ui\base.hpp), so its properties are written out here.

class ALife_WebUI
{
    idd = 6200;
    movingEnable = 0;
    enableSimulation = 1;
    onUnload = "['unload'] call ALife_fnc_webUI";

    class controls
    {
        class Browser
        {
            idc = 6201;
            type = 106;             // CT_WEBBROWSER
            style = 0;
            allowExternalURL = 0;   // only pages from the mission
            url = "";
            x = "safezoneX + safezoneW * 0.25";
            y = "safezoneY + safezoneH * 0.2";
            w = "safezoneW * 0.5";
            h = "safezoneH * 0.6";
        };
    };
};
