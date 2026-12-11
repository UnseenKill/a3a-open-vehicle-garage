#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onMiniButtonClicked

Description:
    Handles the rename mini button click.

Parameters:
    0: _control - Mini button control <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onMiniButtonClicked),_dialog);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);
if !assert(!isNil "_vehicle") exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _tabHostCtrl = _controls get "previewTabHostCtrl";
private _currentTab = [] call EFUNC(ui,getCurrentTab);

TRACE_2(QFUNC(onMiniButtonClicked),_currentTab,_tabHostCtrl);

if (_currentTab isNotEqualTo _tabHostCtrl) exitWith {
    [_tabHostCtrl, LINKFUNC(onMiniButtonClicked), _this] spawn EFUNC(ui,setCurrentTab);
};

if (_tabHostCtrl getVariable[QGVAR(isRenaming), false]) exitWith {};
_tabHostCtrl setVariable[QGVAR(isRenaming), true];

private _edit = _controls get "previewVehicleRenameEdit";

_controls get "previewVehicleName" ctrlSetStructuredText parseText "";

// Prefill editbox, set focus
ctrlParentControlsGroup _edit ctrlSetFade 0;
ctrlParentControlsGroup _edit ctrlCommit 0;

private _displayName = _vehicle call["getDisplayName", []];

_edit ctrlEnable true;
_edit ctrlSetText _displayName;
_edit ctrlSetTextSelection[0, count _displayName];

[{ ctrlSetFocus _this }, _edit] call CBA_fnc_execNextFrame;

INFO_2("Vehicle %1: rename from ""%2"" started.",_vehicle call[ARR_2("getUUID",[])],_displayName);

nil;
