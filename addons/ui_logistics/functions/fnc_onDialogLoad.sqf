#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onDialogLoad

Description:
    Set up UI handlers for logistics mini buttons

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogLoad),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[A3OVG_EVENT_UI_DIALOG_UPDATE_UI, LINKFUNC(onUpdateUI)] call EFUNC(ui,subscribeToEvent);

private _garage = _dialog getVariable QEGVAR(ui,garage);
private _tabHost = _dialog displayCtrl IDC_RSCGARAGEDIALOG_GROUP_RESOURCE;
private _statusTexts = [];
private _statusToolTips = [];

[
    [A3OVG_RESUPPLY_AMMO, [[LSTRING(ResourceBar_RearmImpossible_Label), LSTRING(ResourceBar_RearmImpossible_Tooltip)], [LSTRING(ResourceBar_RearmPossible_Label), LSTRING(ResourceBar_RearmPossible_Tooltip)]]],
    [A3OVG_RESUPPLY_REPAIR, [[LSTRING(ResourceBar_RepairImpossible_Label), LSTRING(ResourceBar_RepairImpossible_Tooltip)], [LSTRING(ResourceBar_RepairPossible_Label), LSTRING(ResourceBar_RepairPossible_Tooltip)]]]
] apply {
    _x params["_resupplyType", "_labels"];

    _statusTexts pushBack parseText "&#160;&#160;&#160;";

    private _canResupply = _garage call["canResupply", [_resupplyType]];
    private _check = [QPATHTOEF(ui,icons\checks-red.paa), QPATHTOEF(ui,icons\checks-green.paa)] select _canResupply;
    private _statusLabels = _labels select _canResupply;

    _statusLabels params["_text", "_tooltip"];

    _statusTexts pushBack image _check;
    _statusTexts pushBack parseText "&#160;";
    _statusTexts pushBack parseText format[QUOTE(<t>%1</t>), localize _text];
    _statusToolTips pushBack localize _tooltip;
};

// Remove first padding
_statusTexts deleteAt 0;

// Create common control
private _control = _dialog ctrlCreate["RscStructuredText", -1, _tabHost];
_control ctrlSetPosition[0, 0, 12 * UI_GRID_W, UI_GRID_H];
_control ctrlCommit 0;
_control ctrlSetFont FONT_NAME_DEFAULT;
_control ctrlSetStructuredText composeText _statusTexts;
_control ctrlSetTooltip(_statusToolTips joinString endl);

nil;
