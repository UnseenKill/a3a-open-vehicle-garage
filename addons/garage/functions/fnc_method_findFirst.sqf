#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_findFirst

Description:
    Iterate over vehicles like `findIf` does.

Parameters:
    0: _callback - code to test each vehicle <CODE>

Optional:

Returns:
    <HASHMAP> - First found vehicle hashmap object or `nil` if none matched

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(findFirst);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {};

private _vehicle = nil;
private _toc = _self call["getVehicleTOC", []];
private _index = _toc findIf {
    _vehicle = [_x] call EFUNC(vehicle,load);
    [_vehicle] call _callback;
};

if (_index >= 0) exitWith { _vehicle };

nil;
