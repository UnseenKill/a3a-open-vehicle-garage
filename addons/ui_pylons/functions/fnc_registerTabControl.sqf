#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_registerTabControl

Description:
    Register customization tab control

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
    IDC_RSCGARAGEDIALOG_GROUP_TAB_PYLONS, 21,
    LLSTRING(Tab_Label), QGVAR(TabControl),
    LINKFUNC(onControlCreated),
    LINKFUNC(onControlActivated),
    LINKFUNC(onControlBeforeActivated)
];

nil;
