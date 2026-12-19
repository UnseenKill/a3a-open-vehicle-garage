#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogSwitchTabIndex

Description:
    Switches the active tab in the garage UI.

Parameters:
    0: _tabIndex - Index of the tab to switch to <NUMBER>

Optional:

Example:

Returns:
    <BOOL> indicating whether the tab switch was successful

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_MAKE_SCHEDULED(FUNC(dialogSwitchTabIndex));
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogSwitchTabIndex),_dialog);

if !assert(params[
    ["_tabIndex", nil, [0]]
]) exitWith {};

private _tabHosts = _dialog getVariable QGVAR(tabHosts);
private _tabHostCtrl = _tabHosts select _tabIndex;
private _controls = _dialog getVariable QEGVAR(ui,controls);
private _disable = [];
private _toolbox = _controls get "listTabButtons";

private _result = [A3OVG_EVENT_UI_TABCHANGED_BEFORE, [_tabHostCtrl, _tabIndex]] call EFUNC(core,triggerResultEvent);

if (isNil "_result" && { !isNil { _tabHostCtrl getVariable QGVAR(onBeforeActivateCallback) } }) then {
    LOG_1("tab %1: onBeforeActivateCallback",_tabHostCtrl);
    _result = [_dialog, _tabHostCtrl] call(_tabHostCtrl getVariable QGVAR(onBeforeActivateCallback));
};

if !(isNil "_result") exitWith {
    LOG_1("Tab switch to #%1 prevented by event handler",_tabIndex);
    _toolbox lbSetCurSel(_dialog getVariable QGVAR(currentTabIndex));
    false;
};

_dialog setVariable[QGVAR(previousTabIndex), RETDEF(_dialog getVariable QGVAR(currentTabIndex),_tabIndex)];
_dialog setVariable[QGVAR(currentTabIndex), _tabIndex];

_toolbox lbSetCurSel(_dialog getVariable QGVAR(currentTabIndex));

_tabHosts apply {
    private _isActive = (_x isEqualTo _tabHostCtrl);
    _x setVariable[QGVAR(isActiveTab), _isActive];
    _x ctrlSetFade parseNumber(!_isActive);
    _x ctrlCommit 0.25;

    if !(_isActive) then {
        _disable pushBack _x;
    };
};

waitUntil { ctrlCommitted _tabHostCtrl };

_disable apply {
    _x ctrlEnable false;
    _x ctrlShow false;
};

_tabHostCtrl ctrlShow true;
_tabHostCtrl ctrlEnable true;

if !(isNil { _tabHostCtrl getVariable QGVAR(onActivateCallback) }) then {
    LOG_1("tab %1: onActivateCallback",_tabHostCtrl);
    [_dialog, _tabHostCtrl] call(_tabHostCtrl getVariable QGVAR(onActivateCallback));
};

[A3OVG_EVENT_UI_TABCHANGED_AFTER, [_tabHostCtrl, _tabIndex]] call EFUNC(core,triggerLocalEvent);

[{ ctrlSetFocus _this }, _tabHostCtrl] call CBA_fnc_execNextFrame;

true;
