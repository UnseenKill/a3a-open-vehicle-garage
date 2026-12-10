#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onDialogLoad

Description:
    Set up UI handlers for customization tab

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogLoad),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, LINKFUNC(updateCamera)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_DIALOG_UNLOAD, LINKFUNC(onDialogUnload)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT, LINKFUNC(onEventVehicleSelectedPlacement)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, {
    params[["_vehicle", nil]];
    _thisArgs params[["_dialog", nil, [displayNull]]];
    private _controls = _dialog getVariable QEGVAR(ui,controls);
    private _tabHostCtrl = _controls get "customizeTabHostCtrl";

    if (_tabHostCtrl getVariable[QEGVAR(ui,isActiveTab), false]) then {
        _tabHostCtrl ctrlSetFade parseNumber isNil "_vehicle";
        _tabHostCtrl ctrlCommit 0;
    };

    if (isNil "_vehicle") exitWith {};

    [] call FUNC(updatePreview);
    [_dialog, _tabHostCtrl] call FUNC(updateUI);
}, [_dialog]] call EFUNC(ui,subscribeToEvent);

nil;
