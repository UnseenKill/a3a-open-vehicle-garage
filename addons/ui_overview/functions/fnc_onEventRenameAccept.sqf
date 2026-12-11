#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onEventRenameAccept

Description:
    A3OVG_EVENT_UI_OVERVIEW_RENAME_ACCEPT event handler

Parameters:
    0: _control - control issuing the event <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventRenameAccept),_dialog);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _renameEdit = _controls get "previewVehicleRenameEdit";
private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);
private _displayName = [ctrlText _renameEdit] call CBA_fnc_trim;

if (isNil "_vehicle") exitWith {};
if (_displayName isEqualTo "") exitWith {
    _renameEdit ctrlSetText LLSTRING(Rename_NoEmptyName);
    _renameEdit ctrlSetTextSelection[0, count ctrlText _renameEdit];
    ctrlSetFocus _renameEdit;
};

if (_vehicle call["getDisplayName", []] isEqualTo _displayName) exitWith {
    [A3OVG_EVENT_UI_OVERVIEW_RENAME_ABORT, _this] call EFUNC(core,triggerLocalEvent);
};

INFO_3("Vehicle %1: renamed from ""%2"" to ""%3""",_vehicle,_vehicle call[ARR_2("getDisplayName",[])],_displayName);

// Update stored properties
_vehicle call["setDisplayName", [_displayName]];
_vehicle call["saveProperties", []];

// Update TOC
[_vehicle, false] call EFUNC(vehicle,write);

// Notify of changes
[A3OVG_EVENT_UI_OVERVIEW_RENAME_UI_RESTORE, []] call EFUNC(core,triggerLocalEvent);
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, [_vehicle]] call EFUNC(core,triggerLocalEvent);
[A3OVG_EVENT_VEHICLE_DATA_CHANGED, [_vehicle]] call EFUNC(util,broadcastEvent);

nil;
