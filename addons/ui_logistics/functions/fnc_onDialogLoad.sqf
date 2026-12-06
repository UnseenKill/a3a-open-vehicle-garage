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

private["_control","_text","_check"];

// Rearm
_control = _dialog ctrlCreate["RscStructuredText", -1, _tabHost];
_text = [];
_check = [QPATHTOEF(ui,icons\checks-red.paa), QPATHTOEF(ui,icons\checks-green.paa)] select(_garage call["canResupply", [A3OVG_RESUPPLY_AMMO]]);

_text pushBack image _check;
_text pushBack parseText "&#160;";
_text pushBack parseText format[QUOTE(<t>%1</t>), LLSTRING(ResourceBar_CanRearm_Label)];

_control ctrlSetPosition[0, 0, 6 * UI_GRID_W, UI_GRID_H];
_control ctrlCommit 0;
_control ctrlSetFont FONT_NAME_DEFAULT;
_control ctrlSetStructuredText composeText _text;
_control ctrlSetTooltip LLSTRING(ResourceBar_CanRearm_Tooltip);

// Repair
_control = _dialog ctrlCreate["RscStructuredText", -1, _tabHost];
_text = [];
_check = [QPATHTOEF(ui,icons\checks-red.paa), QPATHTOEF(ui,icons\checks-green.paa)] select(_garage call["canResupply", [A3OVG_RESUPPLY_REPAIR]]);

_text pushBack image _check;
_text pushBack parseText "&#160;";
_text pushBack parseText format[QUOTE(<t>%1</t>), LLSTRING(ResourceBar_CanRepair_Label)];

_control ctrlSetPosition[6 * UI_GRID_W, 0, 6 * UI_GRID_W, UI_GRID_H];
_control ctrlCommit 0;
_control ctrlSetFont FONT_NAME_DEFAULT;
_control ctrlSetStructuredText composeText _text;
_control ctrlSetTooltip LLSTRING(ResourceBar_CanRepair_Tooltip);

nil;
