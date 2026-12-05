#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_registerTabControl

Description:
    A3OVG_EVENT_UI_SETUP_REGISTER_TABS event handler

Parameters:
    0: _tabControls - Tab controls registration array <ARRAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(registerTabControl),_this);

if !assert(params[
    ["_tabControls", nil, [[]]]
]) exitWith {};

_tabControls pushBack[
    IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW, 10,
    LLSTRING(Tab_Label), QGVAR(TabControl),
    LINKFUNC(onControlCreated)
];

nil;
