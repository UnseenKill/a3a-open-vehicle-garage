#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogUpdateResupplyGauges

Description:
    Update resupply gauges in garage dialog

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogUpdateResupplyGauges),_display);
A3OVG_MAKE_SCHEDULED(FUNC(dialogUpdateResupplyGauges));

private _garage = _display getVariable QGVAR(garage);
private _resupplyMap = [
    [A3OVG_RESUPPLY_AMMO, LSTRING(GarageDialog_Resupply_Status_NoAmmoVehicles), LSTRING(GarageDialog_Resupply_Label_Ammo), IDC_RSCGARAGEDIALOG_PROGRESS_AMMO, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_AMMO],
    [A3OVG_RESUPPLY_FUEL, LSTRING(GarageDialog_Resupply_Status_NoFuelVehicles), LSTRING(GarageDialog_Resupply_Label_Fuel), IDC_RSCGARAGEDIALOG_PROGRESS_FUEL, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_FUEL],
    [A3OVG_RESUPPLY_REPAIR, LSTRING(GarageDialog_Resupply_Status_NoRepairVehicles), LSTRING(GarageDialog_Resupply_Label_Repair), IDC_RSCGARAGEDIALOG_PROGRESS_REPAIR, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_REPAIR]
];

private _tooltips = [_resupplyMap, [], {
    _x params["_type","_tooltipText","_labelText","_progressIDC","_textIDC"];

    private _resupply = _garage call["getResupply", [_type]];
    private _progressCtrl = _display displayCtrl _progressIDC;

    if (_resupply get "vehicles" isEqualTo []) then {
        _progressCtrl progressSetPosition 0.02;
        _accumulator pushBack localize _tooltipText;
        _display displayCtrl _textIDC ctrlSetText localize _labelText;
        _display displayCtrl _textIDC ctrlSetTooltip localize _tooltipText;
    } else {
        private _totalCurrent = _resupply get "current";
        private _totalMax = _resupply get "max";
        private _isVanilla = _resupply get "vanilla";

        if (_totalMax > 0) then {
            _progressCtrl progressSetPosition (_totalCurrent / _totalMax);
            _display displayCtrl _textIDC ctrlSetText format["%1 (%2%3)", localize _labelText, (100 * progressPosition _progressCtrl) toFixed 0, "%"];

            if !(_isVanilla) then {
                _display displayCtrl _textIDC ctrlSetTooltip format["%1 / %2l", _totalCurrent, _totalMax];
            };
        } else {
            _progressCtrl progressSetPosition 0.02;
            _display displayCtrl _textIDC ctrlSetText localize _labelText;
        };

    };

    _progressCtrl ctrlSetTextColor([progressPosition _progressCtrl, [1,0,0,1], [0,0.8,0,1]] call EFUNC(util,interpolateColor));
    _accumulator;
}] call CBA_fnc_inject;

_display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_LABEL ctrlSetTooltip (_tooltips joinString endl);

nil;
