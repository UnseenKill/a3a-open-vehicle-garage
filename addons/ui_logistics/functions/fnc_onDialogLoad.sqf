#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onDialogLoad

Description:
    Set up UI handlers for logistics mini buttons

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

[A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE, LINKFUNC(onDialogDataLoadingDone), [_dialog]] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_DIALOG_UPDATE_UI, LINKFUNC(onUpdateUI)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onEventVehicleSelectionChanged), [_dialog]] call EFUNC(ui,subscribeToEvent);

[_dialog] call FUNC(createElements);

nil;
