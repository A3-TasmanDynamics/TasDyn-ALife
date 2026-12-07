/*
    ALife_fnc_vehicleApply (client, called by the server)

    Applies a vehicle action where the vehicle is local (whoever it belongs
    to on the network); ALife_fnc_vehicleAction has already checked it.

        ["push", vehicle, velocity]
        ["tyres", vehicle]         - spike strip: pop its tyres
        ["unflip", vehicle]        - back on its wheels (up to 3 tries). It
                                     can't be damaged meanwhile, until it's
                                     upright and has stopped moving (10 s at
                                     most); then damage is back as it was.
                                     allowDamage only counts where the
                                     vehicle is local, hence here.
*/

params [["_mode", "", [""]], ["_vehicle", objNull, [objNull]], ["_value", [], [[]]]];

if (isNull _vehicle || { !local _vehicle }) exitWith {};

switch (_mode) do {
    case "tyres": { [_vehicle] call ALife_fnc_vehicleTyres; };
    case "unflip": {
        if (_vehicle getVariable ["alife_unflipping", false]) exitWith {};
        _vehicle setVariable ["alife_unflipping", true, true];
        _vehicle spawn {
            private _veh = _this;
            private _wasAllowed = isDamageAllowed _veh;
            _veh allowDamage false;
            private _tries = 0;
            while { alive _veh && { local _veh } && { _tries < 3 } && { (vectorUp _veh select 2) < 0.8 } } do {
                _tries = _tries + 1;
                private _pos = getPosATL _veh;
                _veh setVelocity [0, 0, 0];
                _veh setPosATL [_pos select 0, _pos select 1, (_pos select 2) + 0.5];
                _veh setVectorUp surfaceNormal _pos;
                sleep 2;
            };
            // Damage back once it's upright and still (or after 10 s).
            private _until = time + 10;
            waitUntil { sleep 0.25; !alive _veh || { time > _until } || { (vectorUp _veh select 2) >= 0.8 && { vectorMagnitude velocity _veh < 0.5 } } };
            if (_wasAllowed) then { _veh allowDamage true; };
            _veh setVariable ["alife_unflipping", false, true];
        };
    };
    case "push": {
        if (_value isEqualTypeArray [0, 0, 0] && { vectorMagnitude _value <= 6 }) then { _vehicle setVelocity _value; };
    };
};
