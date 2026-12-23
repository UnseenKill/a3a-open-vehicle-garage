#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_fuelRequirement

Description:
    Calculate how much fuel stock is needed to fill a vehicle.

Parameters:
    0: _className - Vehicle classname <STRING>
    1: _currentFuel - Current fuel level, 0 to 1 <NUMBER>
    2: _vanilla - Whether the stock is measured in vanilla cargo units <BOOL>

Optional:

Returns:
    <NUMBER> - Amount of stock to draw, in the stock's unit; -1 if unknown

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(fuelRequirement),_this);

if !assert(params[
    ["_className", nil, [""]],
    ["_currentFuel", nil, [0]],
    ["_vanilla", nil, [true]]
]) exitWith { -1 };

A3OVG_GET_CONFIG(_config);

if (_vanilla) exitWith {
    [_config >> "Garage" >> "Resupply" >> "VanillaConsumption" >> A3OVG_RESUPPLY_FUEL, "NUMBER", -1] call CBA_fnc_getConfigEntry;
};

// Same tank capacity lookup as ACE refuel, which falls back to the vanilla value
private _vehicleConfig = configFile >> "CfgVehicles" >> _className;
private _capacity = getNumber(_vehicleConfig >> "ace_refuel_fuelCapacity");
if (_capacity == 0) then {
    _capacity = getNumber(_vehicleConfig >> "fuelCapacity");
};

if (_capacity > 0) then { (1 - _currentFuel) * _capacity } else { -1 };
