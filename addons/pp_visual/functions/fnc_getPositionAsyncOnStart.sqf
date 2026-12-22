#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_visual_fnc_getPositionAsyncOnStart

Description:
    Callback function triggered when the asynchronous position retrieval is successfully completed.

Parameters:
    0: _vehicle - Placed vehicle object <OBJECT>
    1: _params - Additional callback parameters <ARRAY>
        [0] - _positionProvider - Placement provider object <HASHMAP>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(getPositionAsyncOnStart),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_params", nil, [[]]]
]) exitWith {};

if !assert(_params params[
    ["_positionProvider", nil, [createHashMap]]
]) exitWith {};

_positionProvider call["hydrateVehicle", [_vehicle]];

[A3OVG_EVENT_VEHICLE_PLACEMENT_START, [_positionProvider call["getRequest", []], _vehicle, player]] call EFUNC(core,triggerLocalEvent);

nil;
