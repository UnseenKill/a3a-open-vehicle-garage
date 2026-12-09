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
TRACE_1(QFUNC(onControlBeforeActivated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith { false };
if !assert(!isNull _dialog) exitWith { false };
if !assert(!isNull _tabHostCtrl) exitWith { false };

_dialog setVariable[QGVAR(pylonMagazines), nil];

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);
if (isNil "_vehicle") exitWith { false };

private _aircraft = _vehicle get "_className";
if !(_aircraft isKindOf "Air") exitWith { false };

nil;
