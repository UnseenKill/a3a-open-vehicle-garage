#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onEventVehicleSelectionChanged

Description:
    A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED event handler

Parameters:

Optional:
    0: _vehicle - New UI selected vehicle (can be `nil`) <HASHMAP>

Injected parameters (_thisArgs):
    0: _dialog - Garage dialog <DISPLAY>

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventVehicleSelectionChanged),_this);

private _vehicle = param[0, nil, [createHashMap]];

if (isNil "_vehicle") exitWith {};

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[_dialog] call FUNC(updateLogistics);

nil;
