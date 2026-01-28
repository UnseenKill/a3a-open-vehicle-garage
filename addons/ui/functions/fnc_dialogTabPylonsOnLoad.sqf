#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTabPylonsOnLoad

Description:
    Initialize pylons tab group host control

Parameters:
    0: _tabHostCtrl - Tab host control <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE_WAIT_FOR_DISPLAY(QFUNC(dialogTabPylonsOnLoad),_display);

if !assert(params[
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private["_control"];

// Preset selection handler. Outside everything else, because control isn't
// dynamically created like the combos.
_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;
_control ctrlAddEventHandler["LBSelChanged", { call FUNC(dialogTabPylonsOnPresetSelect) }];

// Mirror checkbox handler; also outside everything else. Same reason as above.
_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_CHECKBOX_TAB_PYLONS_MIRROR;
_control ctrlAddEventHandler["CheckedChanged", { call FUNC(dialogTabPylonsOnMirror) }];

// Vehicle selection changed handler
[A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, { call FUNC(dialogTabPylonsOnVehicleSelectionChanged) }] call FUNC(subscribeToEvent);

nil;
