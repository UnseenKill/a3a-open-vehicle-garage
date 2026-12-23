#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_createElements

Description:
    Create rearm, repair and refueling UI elements

    Elements are created dynamically; they're not part of the dialog config

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(createElements),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _tabHost = _dialog displayCtrl IDC_RSCGARAGEDIALOG_GROUP_RESOURCE;

// Create common control for rearm/repair status
private _control = _dialog ctrlCreate["RscStructuredText", -1, _tabHost];
_control ctrlSetPosition[0, 0, 12 * UI_GRID_W, UI_GRID_H];
_control ctrlCommit 0;
_control ctrlSetFont FONT_NAME_DEFAULT;

_controls set["resourcesStatusCommon", _control];

// Fuel gauge
private _fuelProgress = _dialog ctrlCreate[QGVAR(RscProgress), -1, _tabHost];
private _fuelText = _dialog ctrlCreate[QGVAR(RscFuelStatusText), -1, _tabHost];

_fuelText ctrlSetPosition[UI_TABHOSTCTL_WIDTH - 8 * UI_GRID_W, 0, 8 * UI_GRID_W, UI_GRID_H];
_fuelText ctrlCommit 0;

_fuelProgress progressSetPosition 0.01;
_fuelProgress ctrlSetPosition[UI_TABHOSTCTL_WIDTH - 8 * UI_GRID_W, 0, 8 * UI_GRID_W, UI_GRID_H];
_fuelProgress ctrlCommit 0;

_controls set["resourcesFuelProgress", _fuelProgress];
_controls set["resourcesFuelStatusText", _fuelText];

nil;
