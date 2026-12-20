#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_visual_fnc_getPositionAsyncOnAbort

Description:
    Callback function triggered when the asynchronous position retrieval is aborted.

Parameters:
    0: _vehicleClass - Vehicle class name <STRING>
    1: _params - Additional callback parameters <ARRAY>
        [0] - _uuid - Vehicle UUID <STRING>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(getPositionAsyncOnAbort),_this);

if !assert(params[
    ["_vehicleClass", nil, [""]],
    ["_params", nil, [[]]]
]) exitWith {};

if !assert(_params params[
    ["_uuid", nil, [""]],
    ["_request", nil, [createHashMap]]
]) exitWith {};

LOG_2("Placement of vehicle class %1 aborted; resetting mutex for UUID %2.",_vehicleClass,_uuid);
[_uuid, objNull] remoteExec[QEFUNC(core,setMutex), 2];

[A3OVG_EVENT_VEHICLE_PLACEMENT_ABORT, [_request, _uuid, player]] call EFUNC(core,triggerLocalEvent);

nil;
