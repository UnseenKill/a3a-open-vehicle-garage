#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogRegisterTabControls

Description:
    Register tab controls for the Garage Dialog.

Parameters:
    0: _display - The UI dialog display object <DISPLAY>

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
    ["_display", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _display) exitWith {};

private _tabControls = [];
[A3OVG_EVENT_UI_SETUP_REGISTER_TABS, [_tabControls]] call CBA_fnc_localEvent;

LOG_1("%1 tab host controls registered",count _tabControls);

private _info = _tabControls apply {
    _x params["", "_priority"];
    [_priority, _x];
};

_info sort true;

private _tabHostCtrl = _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TABHOST;
private _tabHosts = _info apply { _x select -1 } apply {
    _x params["_idc","","_label","_className"];

    private _control = _display ctrlCreate[_className, _idc, _tabHostCtrl];

    _control setVariable[QGVAR(label), _label];
    _control ctrlSetFade 1;
    _control ctrlCommit 0;
    _control;
};

_display setVariable[QGVAR(tabHosts), [_display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT] + _tabHosts];

/*
for "_n" from 0 to 10 do {
    private _text = _display ctrlCreate["RscText", -1];
    _text setVariable[QGVAR(label), format ["Text %1", _n]];
    _text ctrlSetFade 1;
    _text ctrlCommit 0;

    _display getVariable QGVAR(tabHosts) pushBack _text;
};
*/

[A3OVG_EVENT_UI_RENDER_TAB_BUTTONS, []] call CBA_fnc_localEvent;

nil;
