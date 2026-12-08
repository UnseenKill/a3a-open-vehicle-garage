#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onDialogLoad

Description:
    Set up UI handlers for pylons UI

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

[A3OVG_EVENT_UI_TABCHANGED_BEFORE, {
    TRACE_1(A3OVG_EVENT_UI_TABCHANGED_BEFORE,_this);

    false;
}] call EFUNC(ui,subscribeToEvent);

nil;
