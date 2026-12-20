#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogUpdateUI

Description:
    Updates the vehicle dialog UI elements based on the current state.

Parameters:
    0: _isUiAvailable - Whether to lock UI <BOOL>

Optional:
    1: _hardLock - Lock the tree control, too <BOOL> Default: false
    2: _queueUpdate - Whether the UI update can be delayed <BOOL> Default: true

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogUpdateUI),_dialog);

#define APPLY_LOCK() if true then { \
    allControls _hostCtrl select { ctrlType _x in[CT_ACTIVETEXT, CT_BUTTON] } apply { \
        _x ctrlEnable !(_isLocked); \
    }; \
}

private _params = _this;

if (_params isEqualTo []) then {
    _params = [false, false, false];
};

if !assert(_params params[
    ["_isUiAvailable", nil, [false]]
]) exitWith {};

private _queueUpdate = _params param[2, true, [true]];

if (_queueUpdate) exitWith {
    if (isNil QGVAR(delayUpdateUI)) then {
        [FUNC(dialogUpdateUI), []] call CBA_fnc_execNextFrame;
    };

    GVAR(delayUpdateUI) = [diag_frameNo + 5, _this];
};

RETDEF(GVAR(delayUpdateUI),[ARR_2(0,_this)]) params["_frame","_args"];
if (_frame > diag_frameNo) exitWith {
    [FUNC(dialogUpdateUI), []] call CBA_fnc_execNextFrame;
};
GVAR(delayUpdateUI) = nil;

_isUiAvailable = _args select 0;
private _hardLock = _args param[1, false, [true]];

TRACE_2(QFUNC(dialogUpdateUI),_isUiAvailable,_hardLock);

private _controls = _dialog getVariable QGVAR(controls);
private _vehicle = _dialog getVariable QGVAR(vehicle);
private _haveSelection = !(isNil "_vehicle");
private ["_control","_hostCtrl","_isLocked"];

// Buttons below the vehicle tree
_hostCtrl = _controls get "hostGrpButtons";
_isLocked = !_isUiAvailable || { !_haveSelection };

APPLY_LOCK();

// Select button
if (!_isLocked && { _vehicle call["isLocked", []] }) then {
    _hostCtrl = _controls get "btnSelect";
    _hostCtrl ctrlEnable false;
};

// Mini buttons above the vehicle tree
_isLocked = !_isUiAvailable || { !_haveSelection };

[IDC_RSCGARAGEDIALOG_BTN_MINI_LOCK, IDC_RSCGARAGEDIALOG_BTN_MINI_RENAME] apply {
    private _button = _dialog displayCtrl _x;
    _button ctrlEnable !(_isLocked);
};

// Tab selection buttons
_hostCtrl = _controls get "listTabButtons";
_isLocked = !_isUiAvailable || { !_haveSelection };
_hostCtrl ctrlEnable !(_isLocked);

#ifdef IDC_RSCGARAGEDIALOG_BTN_TAB_DEBUGACTION
_control = _hostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_TAB_DEBUGACTION;
if (_control isEqualType controlNull && { !isNull(_control) }) then {
    _control ctrlEnable true;
};
#endif // IDC_RSCGARAGEDIALOG_BTN_TAB_DEBUGACTION

// Tree control
_hostCtrl = _controls get "treeView";
_isLocked = !_isUiAvailable && { _hardLock };

_hostCtrl ctrlEnable !(_isLocked);

// Update lock button and mini-button text according to vehicle selection
private _label = [LSTRING(GarageDialog_BtnLock_Label), LSTRING(GarageDialog_BtnUnlock_Label)] select(
    !(isNil "_vehicle") && { _vehicle call["isLocked", []] }
);

_dialog displayCtrl IDC_RSCGARAGEDIALOG_BTN_LOCK ctrlSetText localize _label;
_dialog displayCtrl IDC_RSCGARAGEDIALOG_BTN_MINI_LOCK ctrlSetTooltip localize _label;

[A3OVG_EVENT_UI_DIALOG_UPDATE_UI, [_dialog, !_isUiAvailable || _hardLock]] call EFUNC(core,triggerLocalEvent);

nil;
