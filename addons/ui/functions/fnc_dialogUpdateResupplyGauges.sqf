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

private _toc = _display getVariable QGVAR(toc);
private _resupply = createHashMapFromArray(
    [A3OVG_RESUPPLY_AMMO, A3OVG_RESUPPLY_FUEL, A3OVG_RESUPPLY_REPAIR] apply {
        private _type = _x;
        [_type, keys _toc select {
            !isNil { _toc get _x get "resupply" } &&
            { _toc get _x get "resupply" get _type };
        }]
    }
);
private _resupplyMap = createHashMapFromArray[
    [A3OVG_RESUPPLY_AMMO, [LSTRING(GarageDialog_Resupply_Status_NoAmmoVehicles), LSTRING(GarageDialog_Resupply_Label_Ammo), IDC_RSCGARAGEDIALOG_PROGRESS_AMMO, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_AMMO]],
    [A3OVG_RESUPPLY_FUEL, [LSTRING(GarageDialog_Resupply_Status_NoFuelVehicles), LSTRING(GarageDialog_Resupply_Label_Fuel), IDC_RSCGARAGEDIALOG_PROGRESS_FUEL, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_FUEL]],
    [A3OVG_RESUPPLY_REPAIR, [LSTRING(GarageDialog_Resupply_Status_NoRepairVehicles), LSTRING(GarageDialog_Resupply_Label_Repair), IDC_RSCGARAGEDIALOG_PROGRESS_REPAIR, IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_REPAIR]]
];
private _uuids = flatten values _resupply;
private _tooltips = [];
private _vehicles = if (_uuids isEqualTo []) then {
    createHashMap;
} else {
    private _waitUUID = [] call CBA_fnc_createUUID;
    [_waitUUID, owner player, _uuids] remoteExecCall[QEFUNC(core,loadVehicleUUIDs), 2];

    INFO_1("Sent vehicle UUIDs request to server as request %1",_waitUUID);

    private _stamp = diag_tickTime;

    waitUntil {
        (isNil { uiNamespace getVariable QGVAR(dialog) }) ||
        { missionNamespace getVariable[_waitUUID, false] isEqualType [] } ||
        { (diag_tickTime - _stamp) > 10 };
    };

    if (isNil { uiNamespace getVariable QGVAR(dialog) }) exitWith {
        INFO_1("Garage Dialog closed before vehicle UUIDs received from server (%1).",_waitUUID);
    };

    private _vehicles = missionNamespace getVariable _waitUUID;
    missionNamespace setVariable[_waitUUID, nil];
    createHashMapFromArray(_vehicles apply {
        [_x call["getUUID", [[]]], _x];
    });
};

TRACE_1(QFUNC(dialogUpdateResupplyGauges),_uuids);

_resupplyMap apply {
    private _type = _x;
    _y params["_tooltipText","_labelText","_progressIDC","_textIDC"];

    private _progressCtrl = _display displayCtrl _progressIDC;

    if (_resupply get _type isEqualTo []) then {
        _progressCtrl progressSetPosition 0.02;
        _tooltips pushBack localize _tooltipText;
        _display displayCtrl _textIDC ctrlSetText localize _labelText;
        _display displayCtrl _textIDC ctrlSetTooltip localize _tooltipText;
    } else {
        private _totalCurrent = 0;
        private _totalMax = 0;
        private _isVanilla = true;

        _resupply get _type apply {
            private _vehicle = _vehicles getOrDefault[_x, false];
            if (_vehicle isEqualTo false) then { continue };
            private _gauge = _vehicle call["getResupplyGauge", [_type]];
            if !assert(_gauge isNotEqualTo false) then { continue };
            _gauge params [["_current", 0], ["_max", 0], ["_vanilla", true]];
            _totalCurrent = _totalCurrent + _current;
            _totalMax = _totalMax + _max;
            _isVanilla = _vanilla;
        };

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
};

_display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_LABEL ctrlSetTooltip (_tooltips joinString endl);

nil;
