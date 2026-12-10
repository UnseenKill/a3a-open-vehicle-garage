#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onEventVehicleSelectionChanged

Description:
    A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED event handler

Parameters:

Optional:
    0: _vehicle - New UI selected vehicle (can be `nil`) <HASHMAP>

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventVehicleSelectionChanged),_dialog);

private _vehicle = param[0, nil];
private _controls = _dialog getVariable QEGVAR(ui,controls);
private _tabHostCtrl = _controls get "customizeTabHostCtrl";

if (_tabHostCtrl getVariable[QEGVAR(ui,isActiveTab), false]) then {
    _tabHostCtrl ctrlSetFade parseNumber isNil "_vehicle";
    _tabHostCtrl ctrlCommit 0;
};

if (isNil "_vehicle") exitWith {};

[] call FUNC(updatePreview);
[_dialog, _tabHostCtrl] call FUNC(updateUI);

nil;
