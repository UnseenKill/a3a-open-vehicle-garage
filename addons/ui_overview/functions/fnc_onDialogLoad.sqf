#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onDialogLoad

Description:
    Set up UI handlers for overview UI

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

[A3OVG_EVENT_UI_OVERVIEW_RENAME_ACCEPT, LINKFUNC(onEventRenameAccept)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_OVERVIEW_RENAME_ABORT, LINKFUNC(onEventRenameAbort)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_OVERVIEW_RENAME_UI_RESTORE, LINKFUNC(onEventRenameUIRestore)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_OVERVIEW_UPDATE, LINKFUNC(onSelectionChanged)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED, LINKFUNC(onSelectionChanged)] call EFUNC(ui,subscribeToEvent);

nil;
