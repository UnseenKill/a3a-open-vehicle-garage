#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onEventRenameUIRestore

Description:
    A3OVG_EVENT_UI_OVERVIEW_RENAME_UI_RESTORE event handler

Parameters:

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventRenameUIRestore),_dialog);

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _renameEdit = _controls get "previewVehicleRenameEdit";

if !(_controls get "previewTabHostCtrl" getVariable[QGVAR(isRenaming), false]) exitWith {};

_renameEdit ctrlSetText "";
_renameEdit ctrlEnable false;

_controls get "previewTabHostCtrl" setVariable[QGVAR(isRenaming), nil];

ctrlParentControlsGroup _renameEdit ctrlSetFade 1;
ctrlParentControlsGroup _renameEdit ctrlCommit 0;

[A3OVG_EVENT_UI_OVERVIEW_UPDATE, [_dialog getVariable QEGVAR(ui,vehicle)]] call EFUNC(core,triggerLocalEvent);

nil;
