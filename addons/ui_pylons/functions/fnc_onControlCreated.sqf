#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onControlCreated

Description:
    Called when this addon's "dialog" (controls group) is created

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was created <CONTROL>
    2: _idc - Control IDC <NUMBER>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlCreated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]],
    ["_idc", nil, [0]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);

_controls set["pylonsAircraftPicture", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TAB_PYLONS_AIRCRAFT_PICTURE];
_controls set["pylonsCheckMirror", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TAB_PYLONS_CHECKBOX_MIRROR];
_controls set["pylonsComboPresets", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TAB_PYLONS_COMBO_PRESETS];
_controls set["pylonsDynamicPylonsHostCtrl", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TAB_PYLONS_GROUP_DYNAMICPYLONSHOST];
_controls set["pylonsTabHostCtrl", _tabHostCtrl];

// Preset selection handler. Outside everything else, because control isn't
// dynamically created like the combos.
_controls get "pylonsComboPresets" ctrlAddEventHandler["LBSelChanged", LINKFUNC(onEventPresetSelect)];

// Mirror checkbox handler; also outside everything else. Same reason as above.
_controls get "pylonsCheckMirror" ctrlAddEventHandler["CheckedChanged", LINKFUNC(onEventMirrorToggle)];

LOG_1("onControlCreated:%1",ctrlPosition(_controls get "pylonsCheckMirror"));

// Vehicle selection changed handler
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onEventVehicleSelectionChanged)] call EFUNC(ui,subscribeToEvent);

nil;
