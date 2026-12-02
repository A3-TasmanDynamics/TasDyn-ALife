/*
    ALife_fnc_houseRequest (server, called by the client: the house menu)

    The only way a client reaches ALife_fnc_house: just its player modes go
    through. (Everything a remote-executed call runs counts as remote
    executed, so ALife_fnc_house can't tell its own server-side callers
    from a client by isRemoteExecuted; this keeps the server-only modes
    off the network instead.)

    Arguments: as ALife_fnc_house -- [mode, unit, house(, player)]
*/

params [["_mode", "", [""]]];

if (!isServer) exitWith {};
if !(_mode in ["buy", "sell", "lock", "storage", "giveKey", "changeLocks", "raid", "breakIn", "finish", "search", "gear", "gearSave", "gearClose", "upgrade", "buildGarage"]) exitWith {};
_this call ALife_fnc_house;
