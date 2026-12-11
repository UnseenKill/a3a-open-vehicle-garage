#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onEventRenameAbort

Description:
    A3OVG_EVENT_UI_OVERVIEW_RENAME_ABORT event handler

Parameters:
    0: _control - control issuing the event <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventRenameAbort),_dialog);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};

TRACE_1(QFUNC(onEventRenameAbort),_thisEvent);

if (_thisEvent isEqualTo "KillFocus" && { _control getVariable[QGVAR(killFocusDelayed), true]}) exitWith {
    _control setVariable[QGVAR(killFocusDelayed), false];
    // Long 50 frame delay because ButtonClick event takes its sweet time to
    // fire; somehow, KillFocus happens way faster before...
    [FUNC(onEventRenameAbort), _this, 50] call CBA_fnc_execAfterNFrames;
};

_control setVariable[QGVAR(killFocusDelayed), nil];

TRACE_2(QFUNC(onEventRenameAbort),_control,focusedCtrl _dialog);

if (_thisEvent in["KillFocus", "EachFrame"] && { _control isEqualTo focusedCtrl _dialog }) exitWith {
    LOG_1("%1 aborted; edit control is active again",_thisEvent);
};

INFO_1("Vehicle %1: rename aborted.",_dialog getVariable QEGVAR(ui,vehicle) call[ARR_2("getUUID",[])]);

[A3OVG_EVENT_UI_OVERVIEW_RENAME_UI_RESTORE, []] call EFUNC(core,triggerLocalEvent);

nil;
