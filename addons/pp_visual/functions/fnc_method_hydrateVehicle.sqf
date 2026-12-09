#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_visual_fnc_method_hydrateVehicle

Description:
    Apply vehicle colors, pylons etc. to vehicle object.

Parameters:
    0: _vehicle - Vehicle object to hydrate <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(hydrateVehicle);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

private _vehicleOO = _self call["getVehicle", []];
private _request = _self call["getRequest", []];

private _serialized = _vehicleOO get "_serialized";
_vehicleOO call["restoreCustomization", [_vehicle, _serialized get "custom"]];

private _pylons = _request get "pylons";
TRACE_1(QFUNC(hydrateVehicle),RETNIL(_pylons));

nil;
