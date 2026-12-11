#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onEventRegisterMiniButtons

Description:
    A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS event handler

Parameters:
    0: _miniButtons - Array of mini button info <ARRAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onEventRegisterMiniButtons),_this);

if !assert(params[
    ["_miniButtons", nil, [[]]]
]) exitWith {};

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_RENAME, 0,
    "\z\a3ovg\addons\ui\icons\action-edit.paa",
    LLSTRING(GarageDialog_BtnMiniRename_Label),
    LINKFUNC(onMiniButtonClicked)
];

nil;
