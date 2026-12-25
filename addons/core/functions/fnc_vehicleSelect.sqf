#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_vehicleSelect

Description:
    Ungarage vehicle.

    Mutex on vehicle must exist before calling this function. See a3ovg_core_fnc_setMutex.

Parameters:
    0: _request - vehicle selection request <HASHMAP>
        - "_pp" : position provider addon name <STRING> (default: "A3OVG_pp_simple")
        - "_vehicle" : vehicle object <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(vehicleSelect));

if !assert(params[
    ["_request", nil, [createHashMap]]
]) exitWith {};

if !assert([_request, [
    ["_pp", QUOTE(DOUBLES(PREFIX,pp_simple)), [""]],
    ["_vehicle", nil, [createHashMap]]
]] call EFUNC(util,validateHashMap)) exitWith {};

private _vehicle = _request get "_vehicle";
if !assert(VALIDATE_OBJECT(_vehicle,QUOTE(DOUBLES(PREFIX,vehicle)))) exitWith {};

private _uuid = _vehicle call["getUUID", []];
private _positionProvider = _request get "_pp";

private _result = ["canVehicleUngarage", [_vehicle, player]] call EFUNC(core,runCallbackVerbose);
if (!isNil "_result") exitWith {
    LOG_3("%1(): un-garaging of ""%2"" declined by callback: %3",QFUNC(vehicleSelect),_vehicle,_result);
    [_uuid, objNull] remoteExecCall[QFUNC(setMutex), 2];
};

TRACE_1(QFUNC(vehicleSelect),_request);
TRACE_2(QFUNC(vehicleSelect),_uuid,_positionProvider);

private _provider = [_positionProvider, [_request, _vehicle]] call EFUNC(util,new);

if !assert(VALIDATE_OBJECT(_provider,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};

try {
    _provider call["getPositionAsync", [LINKFUNC(vehiclePositionClient)]];
} catch {
    ERROR_1("Error trying to get vehicle position from provider: %1",_exception);
    [_uuid, objNull] remoteExecCall[QFUNC(setMutex), 2];
};

nil;
