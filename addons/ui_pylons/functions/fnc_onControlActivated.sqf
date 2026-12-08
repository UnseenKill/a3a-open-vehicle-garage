#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onControlActivated

Description:
    Called when this addon's "dialog" (controls group) tab control is activated

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was activated <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlActivated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

nil;
