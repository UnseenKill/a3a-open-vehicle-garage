#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_doResupply

Description:
    Perform resupply on the given vehicle.

Parameters:
    0: _stock - resupply stock hashmap <HASHMAP>
    1: _type - resupply type <STRING>
    2: _updates - hashmap w/ UUIDs of changed vehicles <HASHMAP>
    3: _vehicle - vehicle to resupply <VEHICLE,OBJECT>

Optional:

Returns:
    <BOOL> - Whether the resupply was successful

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(doResupply);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_stock", nil, [createHashMap]],
    ["_type", nil, [""]],
    ["_updates", nil, [createHashMap]],
    ["_vehicle", nil, [createHashMap, objNull]]
]) exitWith {false};

TRACE_2(QFUNC(method_doResupply),_stock,_type);

private _isRealVehicle = (_vehicle isEqualType objNull);
private _applied = false;
private _fuelLevel = 1;

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        private _className = if (_isRealVehicle) then { typeOf _vehicle } else { _vehicle call["getClassName", []] };
        private _currentFuel = if (_isRealVehicle) then { fuel _vehicle } else { (_vehicle call["getSerialized", []]) get "fuel" get "fuel" };
        private _rawConsumption = 1 - _currentFuel;

        // Amount to draw from the stock, in the stock's unit (cargo fraction or liters)
        private _required = [_className, _currentFuel, _stock get "vanilla"] call EFUNC(vehicle,fuelRequirement);

        if (_required < 0) then {
            WARNING_2("Cannot resupply vehicle %1: unknown consumption for type %2",_vehicle,_type);
        } else {
            private _remaining = _required;
            private _drawn = 0;

            // Drain the stock vehicles in order until the target is covered or the stock is empty
            if (_rawConsumption > 0) then {
                values(_stock get "vehicles") apply {
                    private _taken = _x call["drawResupply", [A3OVG_RESUPPLY_FUEL, _stock get "vanilla", _remaining]];

                    if (_taken > 0) then {
                        _remaining = _remaining - _taken;
                        _drawn = _drawn + _taken;
                        _updates set[_x call["getUUID", []], _x];
                    };
                };
            };

            _stock set["current", (_stock get "current") - _drawn];

            _fuelLevel = if (_drawn >= _required) then { 1 } else { _currentFuel + (1 - _currentFuel) * _drawn / _required };
            _applied = true;
        };
    };

    // Repair and ammo draw from unlimited stock, so nothing is taken from the stock vehicles
    case A3OVG_RESUPPLY_REPAIR: {
        _applied = true;
    };

    // Ammo draws from unlimited stock, see repair above
    case A3OVG_RESUPPLY_AMMO: {
        _applied = true;
    };
};

if (_applied) then {
    if (_isRealVehicle) then {
        [_vehicle, _type, _fuelLevel] call EFUNC(vehicle,resupplyObject);
    } else {
        _vehicle call["resupply", [_type, _fuelLevel]];
        _updates set[_vehicle call["getUUID", []], _vehicle];
    };
};

true;
