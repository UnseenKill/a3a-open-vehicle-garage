#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_apply

Description:
    Apply a callback to each vehicle in the garage.

Parameters:
    0: _callback - code to apply to each vehicle <CODE>

Optional:

Returns:
    <ARRAY> - Array of results from applying the callback to each vehicle

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(apply);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {false};

private _toc = _self call["getVehicleTOC", []];

_toc apply {
    private _uuid = _x;
    private _vehicle = [_uuid] call EFUNC(vehicle,load);

    [_vehicle] call _callback
};
