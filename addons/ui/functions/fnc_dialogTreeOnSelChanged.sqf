#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTreeOnSelChanged

Description:
    Event handler function called when the selection in the vehicle tree view
    changes. Updates the vehicle details display accordingly.

Parameters:
    0: _treeView - Tree view control <CONTROL>
    1: _selectionPath - Array of selected nodes <ARRAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogTreeOnSelChanged),_display);

if !assert(params[
    ["_treeView", nil, [controlNull]],
    ["_selectionPath", nil, [[]]]
]) exitWith {};

private _uuid = _treeView tvData _selectionPath;
private _show = (count _selectionPath > 1) && { _uuid isNotEqualTo "" };

if !(_show) exitWith {
    _display setVariable[QGVAR(vehicle), nil];
    [A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, []] call EFUNC(core,localEvent);
    [false, false] call FUNC(dialogUpdateUI);
};

private _previousVehicle = _display getVariable QGVAR(vehicle);

private _vehicle = _display getVariable QGVAR(vehicles) get _uuid;
if !assert(VALIDATE_OBJECT(_vehicle,QUOTE(DOUBLES(PREFIX,vehicle)))) exitWith {};

if (!isNil "_previousVehicle" && { (_previousVehicle call["getUUID", []]) isEqualTo (_vehicle call["getUUID", []]) }) exitWith {
    LOG_1("Vehicle selection unchanged: %1",_previousVehicle call["getUUID"]);
};

_display setVariable[QGVAR(vehicle), _vehicle];
[A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, [_vehicle]] call EFUNC(core,localEvent);
[true] call FUNC(dialogUpdateUI);

nil;
