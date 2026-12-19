#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_applyCustomization

Description:
    Applies customization to a vehicle based on the provided request.

Parameters:
    0: _responseKey - The response key for the customization request <STRING>
    1: _request - The customization request hash map <HASHMAP>
        - "customization" - The vehicle customization data <ARRAY>
        - "uuid" - The vehicle UUID <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(applyCustomization),_this);
A3OVG_VERIFY_SERVER();

if !assert((isServer && hasInterface) || isRemoteExecuted) exitWith { ERROR_1("%1() is a remote-executed only function",QFUNC(applyCustomization)) };

if !assert(params[
    ["_responseKey", nil, [""]],
    ["_request", nil, [createHashMap]]
]) exitWith {};

if !assert([_request, [
    ["customization", nil, [[]]],
    ["uuid", nil, [""]]
]] call EFUNC(util,validateHashMap)) exitWith {};

private _vehicle = [_request get "uuid"] call EFUNC(vehicle,load);
if !assert(!isNil "_vehicle") exitWith { ERROR_1("No such vehicle ""%1""",_request get "uuid") };

// Avert your eyes...
_vehicle get "_serialized" set["custom", _request get "customization"];
_vehicle call["write", [false]]; // false --> no reserialization

[A3OVG_EVENT_VEHICLE_DATA_CHANGED, [_vehicle]] call EFUNC(core,triggerGlobalEvent);

missionNamespace setVariable[_responseKey, true, remoteExecutedOwner];

nil;
