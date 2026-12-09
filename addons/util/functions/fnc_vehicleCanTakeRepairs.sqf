#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_util_fnc_vehicleCanTakeRepairs

Description:
    Determine if a vehicle can take repairs.

Parameters:
    0: _vehicle - Vehicle to probe <OBJECT,STRING>

Optional:

Example:
    (begin example)
    [vehicle player] call A3OVG_util_fnc_vehicleCanTakeRepairs;
    (end example)

Returns:
    <BOOL> True if the vehicle can take repairs, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleCanTakeRepairs),_this);

if !assert(params[
    ["_vehicle", nil, [objNull, ""]]
]) exitWith { false };
if ((_vehicle isEqualType objNull) && { !assert(!isNull _vehicle) }) exitWith { false };

true;
