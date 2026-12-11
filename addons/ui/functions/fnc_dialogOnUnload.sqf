#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnUnload

Description:
    Handler function called when the Garage Dialog is unloaded/closed.

Parameters:
    0: _dialog - Dialog unloaded <DISPLAY>
    1: _exitCode - Closing code <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogOnUnload),_this);

LOG("Garage Dialog unloading. Cleaning UI namespace.");

// Delete temporary player-side variable
player setVariable[QGVAR(playerSide), nil];

[A3OVG_EVENT_UI_DIALOG_UNLOAD, [uiNamespace getVariable QGVAR(dialog)]] call EFUNC(core,triggerLocalEvent);
    
uiNamespace setVariable[QGVAR(dialog), nil];
uiNamespace getVariable[QGVAR(events), []] apply {
    TRACE_1(QFUNC(dialogOnUnload),_x);
    _x call CBA_fnc_removeEventHandler;
};

nil;
