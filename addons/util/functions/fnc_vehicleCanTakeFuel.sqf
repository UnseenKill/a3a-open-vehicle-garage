#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_util_fnc_vehicleCanTakeFuel

Description:
    Determine if a vehicle can take fuel.

Parameters:
    0: _vehicle - Vehicle to probe <OBJECT,STRING>

Optional:

Example:
    (begin example)
    [vehicle player] call A3OVG_util_fnc_vehicleCanTakeFuel;
    (end example)

Returns:
    <BOOL> True if the vehicle can take fuel, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleCanTakeFuel),_this);

if !assert(params[
    ["_vehicle", nil, [objNull, ""]]
]) exitWith { false };
if ((_vehicle isEqualType objNull) && { !assert(!isNull _vehicle) }) exitWith { false };

// ace_refuel_canReceive
!(_vehicle isKindOf "StaticWeapon");
