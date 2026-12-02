/*
    ALife_fnc_lockerClient (client, called by the server)

    Your locker is ready (ALife_fnc_locker): its gear crate is shown on
    your screen only, Arma's inventory opens on it, and the virtual items
    panel is added to the same screen (ALife_fnc_lockerPanel). Taking or
    putting anything saves it; closing the inventory saves it and the
    server takes the crate away.

    A house's gear storage (ALife_fnc_house "gear") is the same crate with
    the house on it (alife_lockerHouse): saved through the house instead,
    and its items stay in the house's own storage window (no panel here).

        ["opened", crate]
        ["hide", crate]     - someone else's locker crate: not shown here
*/

params [["_mode", "", [""]], ["_box", objNull, [objNull]]];

if (isNull _box || { !hasInterface }) exitWith {};
if (_mode == "hide") exitWith {
    if ((_box getVariable ["alife_lockerOwner", ""]) != getPlayerUID player) then { _box hideObject true; };
};
if (_mode != "opened") exitWith {};

ALife_lockerBox = _box;
_box hideObject false; // (only ever hidden on other players' screens)
if (dialog) then { closeDialog 0; };
player action ["Gear", _box];
[] spawn {
    private _until = diag_tickTime + 5;
    waitUntil { uiSleep 0.05; !isNull (findDisplay 602) || { diag_tickTime > _until } };
    diag_log format ["[ALife] locker: inventory %1 on %2 (crate %3, hidden %4, %5 m)", ["didn't open", "open"] select !isNull (findDisplay 602),
        typeOf ALife_lockerBox, netId ALife_lockerBox, isObjectHidden ALife_lockerBox, round ((player distance ALife_lockerBox) * 10) / 10];
    if (isNull (ALife_lockerBox getVariable ["alife_lockerHouse", objNull])) then { ["build"] call ALife_fnc_lockerPanel; };
};

// "save" / "close" the open crate: a locker's, or a house's gear storage.
ALife_lockerSend = {
    params ["_what", "_box"];
    private _house = _box getVariable ["alife_lockerHouse", objNull];
    if (isNull _house) exitWith { [_what, player] remoteExecCall ["ALife_fnc_locker", 2]; };
    [["gearSave", "gearClose"] select (_what == "close"), player, _house] remoteExecCall ["ALife_fnc_houseRequest", 2];
};

// Saved on every change, and on closing (once).
if (!isNil "ALife_lockerHandlers") then { { player removeEventHandler _x; } forEach ALife_lockerHandlers; };
ALife_lockerHandlers = [
    ["Take", player addEventHandler ["Take", {
        params ["", "_container"];
        if (_container isEqualTo (missionNamespace getVariable ["ALife_lockerBox", objNull])) then { ["save", _container] call ALife_lockerSend; };
    }]],
    ["Put", player addEventHandler ["Put", {
        params ["", "_container"];
        if (_container isEqualTo (missionNamespace getVariable ["ALife_lockerBox", objNull])) then { ["save", _container] call ALife_lockerSend; };
    }]],
    ["InventoryClosed", player addEventHandler ["InventoryClosed", {
        params ["", "_container"];
        private _box = missionNamespace getVariable ["ALife_lockerBox", objNull];
        if (isNull _box || { !(_container isEqualTo _box) }) exitWith {};
        ALife_lockerBox = objNull;
        { player removeEventHandler _x; } forEach ALife_lockerHandlers;
        ALife_lockerHandlers = nil;
        ["close", _box] call ALife_lockerSend;
    }]]
];
