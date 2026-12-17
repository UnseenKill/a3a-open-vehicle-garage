#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_find

Description:
    Iterate over vehicles like `select` does.

Parameters:
    0: _callback - code to test each vehicle <CODE>

Optional:

Returns:
    <ARRAY> - Array of matched results

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(find);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {[]};

[_self call["getVehicleTOC", []], [], {
    private _uuid = _x;
    private _vehicle = [_uuid] call EFUNC(vehicle,load);

    if ([_vehicle] call _callback) then {
        _accumulator pushBack _vehicle;
    };

    _accumulator;
}];
