#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_onVehicleCustomized

Description:
    Callback triggered when ZEN garage is closed

Parameters:
    0: _vehicle - The vehicle that was customized <OBJECT>
    1: _params - Passed parameters array <ARRAY>
        0: _request - The request hash map from placement provider <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_MAKE_SCHEDULED(FUNC(onVehicleCustomized));
TRACE_1(QFUNC(onVehicleCustomized),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_params", nil, [[]]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

if !assert(_params params[
    ["_request", nil, [createHashMap]]
]) exitWith {};

_request set["customization", [_vehicle] call BIS_fnc_getVehicleCustomization];
deleteVehicle _vehicle;

private _responseKey = [] call CBA_fnc_createUUID;

[_responseKey, _request] remoteExecCall[QFUNC(applyCustomization), 2];
private _result = waitUntil[{ !isNil { missionNamespace getVariable _responseKey } }, 5, 1];

if !assert(!isNil "_result") exitWith {
    ERROR("Failed to receive result from applyCustomization");
};

// Open garage dialog again...
missionNamespace setVariable[QEGVAR(ui,vehiclePreselectionUUID), _request get "uuid"];
[] call FUNCMAIN(openGarage);

nil;
