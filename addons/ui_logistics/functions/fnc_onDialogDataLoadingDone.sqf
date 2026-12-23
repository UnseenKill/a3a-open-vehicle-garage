#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onDialogDataLoadingDone

Description:
    A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE event handler

    Triggered every time we get new/first data from garage.

Parameters:

Optional:

Injected parameters (_thisArgs):
    0: _dialog - Garage dialog <DISPLAY>

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogDataLoadingDone),_this);

if !assert(_thisArgs params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[_dialog] call FUNC(updateLogistics);

nil;
