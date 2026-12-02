/*
    ALife_fnc_evidenceDeposit (server only, never called over the network)

    Seized items (a raided house's storage) into the evidence vault. Saved
    by the vault's watcher within 15 s (ALife_fnc_evidence, "load").

    Arguments:
        0: ARRAY  - items [[class, count], ...]
        1: NUMBER - cash
*/

params [["_items", [], [[]]], ["_cash", 0, [0]]];

if (!isServer || { isNil "ALife_evidence" }) exitWith {};
private _store = ALife_evidence get "items";
{ if (_x isEqualTypeParams ["", 0] && { (_x select 1) > 0 }) then { _store set [_x select 0, (_store getOrDefault [_x select 0, 0]) + (_x select 1)]; }; } forEach _items;
ALife_evidence set ["cash", (ALife_evidence get "cash") + (_cash max 0)];
ALife_evidenceDirty = true;
