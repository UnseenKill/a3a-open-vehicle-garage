#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnEventRegisterMiniButtons

Description:
    Register basic mini buttons for dialog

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
TRACE_1(QFUNC(dialogOnEventRegisterMiniButtons),_this);

if !assert(params[
    ["_miniButtons", nil, [[]]]
]) exitWith {};

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_LOCK, 0,
    "\A3\Ui_f\data\GUI\Rsc\RscDisplayDynamicGroups\Lock.paa",
    LLSTRING(GarageDialog_BtnLock_Label),
    LINKFUNC(dialogButtonLockOnClicked)
];

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_RENAME, 0,
    "\z\a3ovg\addons\ui\icons\action-edit.paa",
    LLSTRING(GarageDialog_BtnMiniRename_Label),
    { ERROR("Implement vehicle rename") }
];

nil;
