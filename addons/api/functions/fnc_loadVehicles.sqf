#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_loadVehicles

Description:
    Load vehicles from their UUIDs and execute callback

    Will throw exception on timeout.

Parameters:
    0: _uuidList - List of vehicle UUIDs to load <ARRAY>
    1: _callback - Callback function to execute after loading vehicles <CODE>

Optional:
    2: _callbackArgs - Arguments to pass to the callback function <ARRAY>

Example:
    (begin example)
    [["uuid1", "uuid2"], { code }] call a3ovg_fnc_loadVehicles;
    (end example)

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(loadVehicles),_this);
A3OVG_MAKE_SCHEDULED(FUNCMAIN(loadVehicles));

if !assert(params[
    ["_uuidList", nil, [[]]],
    ["_callback", nil, [{}]]
]) exitWith {};

private _responseKey = [] call CBA_fnc_createUUID;

[_responseKey, clientOwner, _uuidList] remoteExecCall[QEFUNC(core,loadVehicleUUIDs), 2];

private _result = waitUntil[{
    !isNil { missionNamespace getVariable _responseKey }
}, 10, 0.01];

if (isNil "_result") throw format["request %1 timed out", _responseKey];

private _vehicles = missionNamespace getVariable _responseKey;
missionNamespace setVariable[_responseKey, nil];

private _callbackArgs = param[2, nil];

_result = createHashMapFromArray(_vehicles apply {
    [_x call["getUUID", []], _x];
});

[{
    params["_vehicles","_callback","_callbackArgs"];

    private _thisArgs = RETNIL(_callbackArgs);
    [_vehicles] call _callback;
}, [_result, _callback, RETNIL(_callbackArgs)]] call CBA_fnc_directCall;

nil;
