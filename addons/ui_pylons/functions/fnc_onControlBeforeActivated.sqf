#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onControlBeforeActivated

Description:
    Called before addon's "dialog" (controls group) tab control is activated

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was activated <CONTROL>

Optional:

Example:

Returns:
    <ANY>

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onControlBeforeActivated),_display);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith { false };
if !assert(!isNull _dialog) exitWith { false };
if !assert(!isNull _tabHostCtrl) exitWith { false };

private _vehicle = _display getVariable QEGVAR(ui,vehicle);
if (isNil "_vehicle") exitWith { false };

private _aircraft = _vehicle get "_className";
if !(_aircraft isKindOf "Air") exitWith { false };

nil;
