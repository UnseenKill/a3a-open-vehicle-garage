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

private _request = _self call["getRequest", []];
private _vehicleOO = _self call["getVehicle", []];
private _serialized = _vehicleOO get "_serialized";

if ("customization" in _request) then {
    _serialized set["custom", _request get "customization"];
};

_vehicleOO call["restore", [_vehicle, _request get "pylons"]];

nil;
