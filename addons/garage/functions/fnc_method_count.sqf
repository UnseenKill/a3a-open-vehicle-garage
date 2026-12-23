#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_count

Description:
    Count the number of vehicles in the garage that match a given condition.

Parameters:
    0: _callback - code to apply to each vehicle <CODE>

Optional:

Returns:
    <NUMBER> - Number of vehicles matching the callback

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
#pragma hemtt ignore_variables ["_y"]

METHOD_PREAMBLE(count);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {0};

[_self call["getVehicleTOC", []], 0, {
    private _uuid = _x;
    private _entry = _y;

    if ([_entry, _uuid] call _callback) then {
        INC(_accumulator);
    };

    _accumulator;
}] call CBA_fnc_inject;
