#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_resupplyVehicles

Description:
    Resupply vehicles with given resupply type in the garage.

Parameters:
    0: _resupplyType - The type of resupply (refuel/rearm/repair) <STRING>
    1: _vehicles - The vehicles to be resupplied <ARRAY> (of vehicle OO instances)
    2: _callback - Callback after resupply is done <CODE>

Optional:
    3: _arguments - Arguments to pass to the callback <ANY>

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
if (!canSuspend) exitWith { _this spawn FUNC(method_resupplyVehicles) };

A3OVG_VERIFY_CLIENT();
METHOD_PREAMBLE(resupplyVehicles);

if !assert(params[
    ["_resupplyType", nil, [""]],
    ["_vehicles", nil, [[]]],
    ["_callback", nil, [{}]]
]) exitWith {[]};

private _responseKey = [] call CBA_fnc_createUUID;
private _timeout = diag_tickTime + 15; // 15 seconds timeout
[_resupplyType, _vehicles apply {
    if (_x isEqualType objNull) then {
        _x;
    } else {
        _x call["getUUID", []];
    };
}, _responseKey, clientOwner] remoteExecCall[QFUNC(resupplyVehicles), 2];

waitUntil {
    (!isNil { missionNamespace getVariable _responseKey }) ||
    { diag_tickTime > _timeout }
};

if (isNil { missionNamespace getVariable _responseKey }) exitWith {
    WARNING_1("Resupply vehicles timed out for type %1",_resupplyType);
    [];
};

private _response = missionNamespace getVariable _responseKey;
missionNamespace setVariable[_responseKey, nil];

// `_thisArgs` is a promised variable in callback code; can ignore
// "unusedness" here
#pragma hemtt ignore_variables ["_thisArgs"]
isNil {
    private _thisArgs = param[3, nil];
    [_response] call _callback;
};

nil;
