#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_setFaction

Description:
    Set the faction of the vehicle.

Parameters:
    0: _faction - The faction to set for the vehicle <SIDE>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(method_setFaction);

if !assert(params[
    ["_faction", nil, [sideUnknown]]
]) exitWith {};

_self set["_faction", switch(_faction) do {
    case west: { "west" };
    case east: { "east" };
    case independent: { "independent" };
    case civilian: { "civilian" };
    default { "sideUnknown" }
}];

nil;
