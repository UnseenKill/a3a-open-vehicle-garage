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
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onEventVehicleSelectionChanged)] call EFUNC(ui,subscribeToEvent);

nil;
