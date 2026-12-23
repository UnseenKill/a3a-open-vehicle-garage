#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_updateLogistics

Description:
    Update rearm, repair and refuel indicators in the UI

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
TRACE_1(QFUNC(updateLogistics),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _garage = _dialog getVariable QEGVAR(ui,garage);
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

// Update common control
private _control = _controls get "resourcesStatusCommon";
_control ctrlSetStructuredText composeText _statusTexts;
_control ctrlSetTooltip(_statusToolTips joinString endl);

// Fuel gauge
private _resupply = _garage call["getResupply", [A3OVG_RESUPPLY_FUEL]];
private _fuelProgress = _controls get "resourcesFuelProgress";
private _fuelText = _controls get "resourcesFuelStatusText";

_fuelText ctrlSetText LLSTRING(ResourceBar_FuelingImpossible_Label);

if (_resupply get "vehicles" isNotEqualTo []) then {
    TRACE_1(QFUNC(updateLogistics),_resupply);

    private _totalCurrent = _resupply get "current";
    private _totalMax = _resupply get "max";
    private _isVanilla = _resupply get "vanilla";

    if (_totalMax >= 0) then {
        _fuelProgress progressSetPosition(_totalCurrent / _totalMax);

        if !(_isVanilla) then {
            _fuelText ctrlSetText format["%1: %2", LLSTRING(ResourceBar_Fuel_Label), format[
                LELSTRING(ui_overview,GarageDialog_PreviewDynamic_FuelAceCargo_Text),
                round _totalCurrent, round _totalMax, ((100 * progressPosition _fuelProgress) toFixed 0) + "%"
            ]];
        } else {
            _fuelText ctrlSetText format["%1 (%2%3)", LLSTRING(ResourceBar_Fuel_Label), (100 * progressPosition _fuelProgress) toFixed 0, "%"];
        };
    };
};

_fuelProgress ctrlSetTextColor([progressPosition _fuelProgress, [1,0,0,1], [0,0.8,0,1]] call EFUNC(util,interpolateColor));

nil;
