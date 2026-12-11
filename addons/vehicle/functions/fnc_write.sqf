#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_write

Description:
    Commit vehicle OO to storage

Parameters:
    0: _vehicle - Vehicle hashmap object <HASHMAP>

Optional:
    1: _reserialize - Whether to reserialize the vehicle data before writing <BOOL> (default: true)

Example:
    (begin example)
    [_vehicle] call EFUNC(vehicle,write);
    (end example)

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(write),_this);

if !assert(params[
    ["_vehicle", nil, [createHashMap]]
]) exitWith {};

if !(isServer) exitWith {
    _this remoteExecCall[QEFUNC(vehicle,write), 2];
};

private _reserialize = param[1, true, [true]];

_vehicle call["write", [_reserialize]];

nil;
