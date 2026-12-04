#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogSetup

Description:
    Set up event handlers and stuff for the Garage Dialog.

Parameters:
    0: _display - The UI dialog display object <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogSetup),_this);

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};

LOG("Garage Dialog setting up...");

private _tabControls = [];

[A3OVG_UI_EVENT_SETUP_REGISTER_TABS, [_tabControls]] call CBA_fnc_localEvent;
[_tabControls] call EFUNC(ui_overview,registerTabControl);

LOG_1("%1 tab host controls registered",count _tabControls);

private _info = _tabControls apply {
    _x params["", "_priority"];
    [_priority, _x];
};

private _tabHostCtrl = _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TABHOST;

_info sort true;
_info apply { _x select -1 } apply {
    _x params["_idc","","_label","_className"];

    TRACE_3(QFUNC(dialogSetup),_idc,_label,_className);
    private _control = _display ctrlCreate[_className, _idc, _tabHostCtrl];
    TRACE_1(QFUNC(dialogSetup),_control);

    _control ctrlSetFade 0;
    _control ctrlCommit 0;
};

nil;
