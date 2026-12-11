#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_setCurrentTab

Description:
    Sets the current tab control.

Parameters:
    0: _tabHostCtrl - tab control to set as current <CONTROL>

Optional:
    1: _callback - code to execute after _successful_ switch <CODE>
    2: _params - parameters to pass to the callback <ANY>

Example:
    (begin example)
    [_tabHostCtrl, _callback, _params] call FUNC(setCurrentTab);
    (end example)

Returns:
    <BOOL> indicating whether the tab switch was successful

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(setCurrentTab),_dialog);

if !assert(params[
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith { false };

if !assert(canSuspend) exitWith { false };

private _callback = param[1, nil, [{}]];
private _params = param[2, nil];

private _tabHosts = _dialog getVariable QGVAR(tabHosts);
private _currentTab = [] call FUNC(getCurrentTab);

private _success = if (_currentTab isEqualTo _tabHostCtrl) then {
    true;
} else {
    private _index = _tabHosts find _tabHostCtrl;
    TRACE_3(QFUNC(setCurrentTab),_index,_tabHostCtrl,_tabHosts);
    [_index] call FUNC(dialogSwitchTabIndex);
};

if (_success && (!isNil "_callback")) then {
    _params call _callback;
};

_success;
