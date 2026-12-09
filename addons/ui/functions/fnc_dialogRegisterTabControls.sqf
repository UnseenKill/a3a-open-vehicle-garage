#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogRegisterTabControls

Description:
    Register tab controls for the Garage Dialog.

Parameters:
    0: _dialog - The UI dialog display object <DISPLAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogRegisterTabControls),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _tabControls = [];
[A3OVG_EVENT_UI_SETUP_REGISTER_TABS, [_tabControls]] call CBA_fnc_localEvent;

LOG_1("%1 tab host controls registered",count _tabControls);

private _tabHostCtrl = _dialog displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TABHOST;
private _tabHosts = [_tabControls, 1, { _x }] call EFUNC(util,sortAndApply) apply {
    _x params[
        "_idc","","_label","_className",
        ["_onCreateCallback", nil, [{}]],
        ["_onActivateCallback", nil, [{}]],
        ["_onBeforeActivateCallback", nil, [{}]]
    ];

    private _control = _dialog ctrlCreate[_className, _idc, _tabHostCtrl];

    if !(isNil "_onCreateCallback") then {
        [_onCreateCallback, [_dialog, _control, _idc]] call CBA_fnc_execNextFrame;
    };

    _control setVariable[QGVAR(label), _label];

    if !(isNil "_onActivateCallback") then {
        _control setVariable[QGVAR(onActivateCallback), _onActivateCallback];
    };
    
    if !(isNil "_onBeforeActivateCallback") then {
        _control setVariable[QGVAR(onBeforeActivateCallback), _onBeforeActivateCallback];
    };

    _control ctrlSetFade 1;
    _control ctrlCommit 0;
    _control;
};

_dialog setVariable[QGVAR(tabHosts), _tabHosts + [_dialog displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT]];

/*
for "_n" from 0 to 10 do {
    private _text = _dialog ctrlCreate["RscText", -1];
    _text setVariable[QGVAR(label), format ["Text %1", _n]];
    _text ctrlSetFade 1;
    _text ctrlCommit 0;

    _dialog getVariable QGVAR(tabHosts) pushBack _text;
};
*/

[A3OVG_EVENT_UI_RENDER_TAB_BUTTONS, []] call CBA_fnc_localEvent;

nil;
