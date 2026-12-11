#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_getCurrentTab

Description:
    Gets the current tab control.

Parameters:

Optional:

Example:
    (begin example)
    private _tabHostCtrl = [] call FUNC(getCurrentTab);
    (end example)

Returns:
    Current tab control <CONTROL>

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(getCurrentTab),_dialog);

(_dialog getVariable QGVAR(tabHosts)) select(_dialog getVariable QGVAR(currentTabIndex));
