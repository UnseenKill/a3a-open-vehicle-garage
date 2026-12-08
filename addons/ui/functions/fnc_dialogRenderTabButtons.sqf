#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogRenderTabButtons

Description:
    Build tab buttons control toolbox

Parameters:

Optional:
    0: _tabIndex - Index of the first tab to render <NUMBER>

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogRenderTabButtons),_this);

private _display = uiNamespace getVariable QGVAR(dialog);
private _tabIndex = param[0, 0, [0]];
private _tabButtonsList = _display displayCtrl IDC_RSCGARAGEDIALOG_LIST_TAB_BUTTONS;
private _maxButtons = UI_TAB_BUTTONS_MAX;

lbClear _tabButtonsList;

private _tabControls = _display getVariable QGVAR(tabHosts) select {
    !isNil { _x getVariable QGVAR(label) }
};

if (count _tabControls > _maxButtons) then {
    DEC(_maxButtons);
};

private _offset = _tabIndex;
_tabControls select[_tabIndex, _maxButtons] apply {
    private _index = _tabButtonsList lbAdd(_x getVariable QGVAR(label));
    _tabButtonsList lbSetValue[_index, _offset];

    INC(_offset);
};

if (_maxButtons != UI_TAB_BUTTONS_MAX) then {
    private _index = _tabButtonsList lbAdd ">>>";
    _tabButtonsList lbSetValue[_index, -1];
};

_tabButtonsList lbSetCurSel 0;

nil;
