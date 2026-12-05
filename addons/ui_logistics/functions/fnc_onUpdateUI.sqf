#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onUpdateUI

Description:
    Handle updates to the logistics UI, reflecting the current state of the
    dialog elements.

Parameters:
    0: _dialog - The UI dialog display object <DISPLAY>
    1: _isLocked - Whether the dialog UI is locked <BOOL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onUpdateUI),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_isLocked", nil, [true]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _garage = _dialog getVariable QEGVAR(ui,garage);
private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);

[IDC_RSCGARAGEDIALOG_BTN_MINI_REARM, IDC_RSCGARAGEDIALOG_BTN_MINI_REPAIR, IDC_RSCGARAGEDIALOG_BTN_MINI_REFUEL] apply {
    private _idc = _x;
    private _button = _dialog getVariable QEGVAR(ui,miniButtons) get _idc;
    private _resupplyType = _button getVariable QGVAR(resupplyType);
    private _locked = _isLocked;

    if (!_locked && { _resupplyType isNotEqualTo "" }) then {
        _locked = !(_garage call["canResupply", [_resupplyType, _vehicle]]);
    };

    _button ctrlEnable !_locked;
};

nil;
