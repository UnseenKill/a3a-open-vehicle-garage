#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_garageVehicle

Description:
    Put a vehicle into the garage

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _player - Player garaging the vehicle <OBJECT>

Optional:

Example:
    (begin example)
    [vehicle1] call a3ovg_fnc_garageVehicle;
    (end example)

Returns:
    <BOOL> True on success, false on failure

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(garageVehicle));
A3OVG_VERIFY_CLIENT();

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith { false };
if !assert(!isNull _vehicle) exitWith { false };
if !assert(!isNull _player) exitWith { false };

A3OVG_UI_PUSH_CONTEXT();
if !(["canVehicleGarage", [_vehicle, _player]] call EFUNC(core,runCallback)) exitWith {
    LOG_2("vehicle garaging of %1 denied by callback for %2",_vehicle,_player);
    [LELSTRING(UI,VehicleGarageDenied)] call EFUNC(ui,showHint);
    false;
};
A3OVG_UI_POP_CONTEXT();

[_vehicle, _player] call EFUNC(vehicle,garageClient);

true;
