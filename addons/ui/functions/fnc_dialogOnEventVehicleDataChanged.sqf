#define PREAMBLE_TRACE_NO_ARGS
#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnEventVehicleDataChanged

Description:
    CBA event handler function called when a vehicle properties changed.

Parameters:
    0: _vehicle - Vehicle object instance <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogOnEventVehicleDataChanged),_dialog);

if !assert(params[
    ["_vehicle", nil, [createHashMap]]
]) exitWith {};
if !assert(VALIDATE_OBJECT(_vehicle,QUOTE(DOUBLES(PREFIX,vehicle)))) exitWith {};

private _vehicles = _dialog getVariable QGVAR(vehicles);
private _uuid = _vehicle call["getUUID", []];

if !(_uuid in _vehicles) then {
    LOG_2("change event for previously unknown vehicle %1 (%2); adding to vehicles hashmap",_vehicle call[ARR_2("getDisplayName",[])],_uuid);
};

_vehicles set[_uuid, _vehicle];

[_vehicle] call FUNC(dialogTreeUpdateVehicleEntry);

if ((!isNil { _dialog getVariable QGVAR(vehicle) }) && 
    { (_dialog getVariable QGVAR(vehicle) call["getUUID", []]) isEqualTo _uuid }) then {
    [A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, [_dialog getVariable QGVAR(vehicle)]] call EFUNC(core,triggerLocalEvent);
};

nil;
