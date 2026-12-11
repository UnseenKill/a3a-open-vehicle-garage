#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onControlCreated

Description:
    Called when this addon's "dialog" (controls group) is created

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _control - Control that was created <CONTROL>
    2: _idc - Control IDC <NUMBER>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlCreated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_control", nil, [controlNull]],
    ["_idc", nil, [0]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _control) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);

createHashMapFromArray[
    ["previewTabHostCtrl", IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW],
    ["previewVehicleAuthorLogo", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC],
    ["previewVehicleCredit", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_AUTHOR],
    ["previewVehicleEditorPreview", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC_EDITORPREVIEW],
    ["previewVehicleRenameEdit", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_EDIT_VEHICLENAME],
    ["previewVehicleName", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_NAME],
    ["previewVehicleTextHost", IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_GROUP_DYNAMICTEXTHOST]
] apply {
    _controls set[_x, _dialog displayCtrl _y];
};

allControls(_controls get "previewTabHostCtrl") apply { _x ctrlShow false };

_controls get "previewVehicleRenameEdit" ctrlEnable false;
[_controls get "previewVehicleRenameEdit", "KillFocus", A3OVG_EVENT_UI_OVERVIEW_RENAME_ABORT] call EFUNC(ui,ctrlTieEventToEvent);

[IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_BTN_RENAME_ACCEPT, "ButtonClick", A3OVG_EVENT_UI_OVERVIEW_RENAME_ACCEPT] call EFUNC(ui,ctrlTieEventToEvent);
[IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_BTN_RENAME_REJECT, "ButtonClick", A3OVG_EVENT_UI_OVERVIEW_RENAME_ABORT] call EFUNC(ui,ctrlTieEventToEvent);

nil;
