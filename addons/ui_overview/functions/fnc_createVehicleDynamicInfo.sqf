#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_createVehicleDynamicInfo

Description:
    Create dynamic vehicle information controls in the vehicle info dialog.

Parameters:
    0: _hostControl - Host control to create dynamic info controls in <CONTROL>
    1: _uuid - Vehicle UUID <STRING>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(createVehicleDynamicInfo),_dialog);

if !assert(params[
    ["_hostControl", nil, [controlNull]],
    ["_uuid", nil, [""]]
]) exitWith {};

if !assert(!isNull _hostControl) exitWith {};
if !assert(_uuid isNotEqualTo "") exitWith {};

private ["_ctrl"];
private _vehicle = _dialog getVariable QEGVAR(ui,vehicles) get _uuid;

allControls _hostControl apply { ctrlDelete _x };
ctrlPosition _hostControl params[
    "","",
    ["_hostWidth", nil, [0]],
    ["_hostHeight", nil, [0]]
];

/*
_ctrl = _dialog ctrlCreate["RscText", -1, _hostControl];
_ctrl ctrlSetBackgroundColor[1, 1, 0, 0.5];
_ctrl ctrlSetPosition[0, 0, _hostWidth, _hostHeight];
_ctrl ctrlCommit 0;
*/

if (isNil "_vehicle") exitWith {
    _ctrl = _dialog ctrlCreate[QEGVAR(ui,RscText), -1, _hostControl];
    _ctrl ctrlSetTextColor[0.8,0,0,1];
    _ctrl ctrlSetPosition[0, 0, _hostWidth, UI_LINE_HEIGHT];
    _ctrl ctrlCommit 0;
    _ctrl ctrlSetText format["Vehicle UUID %1 is still being loaded...", _uuid];
};

private _data = _vehicle call["getSerialized", []];

if !assert((!isNil "_data") && { _data isEqualType createHashMap}) exitWith {};

private _items = [];
private _line = 0;
private _colorize = {
    params["_value"];
    if (_value == 1) exitWith { [1,1,1,1] };
    [_value, [1,0,0,1], [0,0.8,0,1]] call EFUNC(util,interpolateColor);
};

#define PERCENT(VALUE) (((100 * (VALUE)) toFixed 0) + "%")
#ifndef __A3OVG_PRODUCTION__
_items pushBack ["UUID", _uuid, true];
_items pushBack ["Class name", _data get "class"];
#endif

private["_gauge"];

[
    [A3OVG_RESUPPLY_REPAIR, LSTRING(GarageDialog_PreviewDynamic_Condition_Label)],
    [A3OVG_RESUPPLY_FUEL, LSTRING(GarageDialog_PreviewDynamic_Fuel_Label)],
    [A3OVG_RESUPPLY_AMMO, LSTRING(GarageDialog_PreviewDynamic_Ammo_Label)]
] apply {
    _x params["_type","_label"];
    private _gauge = _vehicle call["getStateGauge", [_type]];
    if (_gauge >= 0) then {
        _items pushBack[localize _label, PERCENT(_gauge), false, [_gauge] call _colorize];
    };
};

_items pushBack [LLSTRING(GarageDialog_PreviewDynamic_Inventory_Label), localize([LSTRING(GarageDialog_PreviewDynamic_InventorySaved_Text), LSTRING(GarageDialog_PreviewDynamic_InventoryEmpty_Text)] select([] isEqualTo(flatten(values(_data get "inventory")))))];

if (_vehicle call["getCanShowPlates", []]) then {
    if ((!isNil { _data get "misc" }) && { false isNotEqualTo(_data get "misc" get "plate") }) then {
        private _plate = _data get "misc" get "plate";
        if (_plate isEqualTo "") then {
            _plate = "N/A";
        };

        _items pushBack [LLSTRING(GarageDialog_PreviewDynamic_Plate_Label), _plate];
    };
};

private _resupply = _data get "resupply";

if (_resupply get A3OVG_RESUPPLY_REPAIR get "cargo" > 0) then {
    _items pushBack[LLSTRING(GarageDialog_PreviewDynamic_RepairCapacity_Label), PERCENT(_resupply get A3OVG_RESUPPLY_REPAIR get "cargo")];
};

if ("aceMax" in (_resupply get A3OVG_RESUPPLY_AMMO) && {(_resupply get A3OVG_RESUPPLY_AMMO get "aceMax") > 0}) then {
    _items pushBack[LLSTRING(GarageDialog_PreviewDynamic_RearmCapacity_Label), format["%1 of %2 (%3)",
        _resupply get A3OVG_RESUPPLY_AMMO get "aceCurrent",
        _resupply get A3OVG_RESUPPLY_AMMO get "aceMax",
        PERCENT((_resupply get A3OVG_RESUPPLY_AMMO get "aceCurrent") / (_resupply get A3OVG_RESUPPLY_AMMO get "aceMax"))]];
} else {
    if (_resupply get A3OVG_RESUPPLY_AMMO get "cargo" > 0) then {
        _items pushBack[LLSTRING(GarageDialog_PreviewDynamic_RearmCapacity_Label), PERCENT(_resupply get A3OVG_RESUPPLY_AMMO get "cargo")];
    };
};

if ("aceMax" in (_resupply get A3OVG_RESUPPLY_FUEL) && {(_resupply get A3OVG_RESUPPLY_FUEL get "aceMax") > 0}) then {
    _items pushBack[LLSTRING(GarageDialog_PreviewDynamic_RefuelCapacity_Label), format[
        LLSTRING(GarageDialog_PreviewDynamic_FuelAceCargo_Text),
        round(_resupply get A3OVG_RESUPPLY_FUEL get "aceCurrent"),
        round(_resupply get A3OVG_RESUPPLY_FUEL get "aceMax"),
        PERCENT((_resupply get A3OVG_RESUPPLY_FUEL get "aceCurrent") / (_resupply get A3OVG_RESUPPLY_FUEL get "aceMax"))]];
} else {
    if (_resupply get A3OVG_RESUPPLY_FUEL get "cargo" > 0) then {
        _items pushBack[LLSTRING(GarageDialog_PreviewDynamic_RefuelCapacity_Label), PERCENT(_resupply get A3OVG_RESUPPLY_FUEL get "cargo")];
    };
};

/*
private _keys = keys _data;
_keys sort true;
_keys apply { _items pushBack[format["<%1>", _x], str(_data get _x)] };
*/

_items apply {
    _x params[
        ["_label", nil, [""]],
        ["_text", nil, [""]],
        ["_edit", false, [true]],
        ["_color", nil, [[]]]
    ];

    _ctrl = _dialog ctrlCreate[QEGVAR(ui,RscText), -1, _hostControl];
    _ctrl ctrlSetPosition[0, _line * UI_LINE_HEIGHT, _hostWidth / 5, UI_LINE_HEIGHT];
    _ctrl ctrlSetFontHeight UI_LINE_HEIGHT;
    _ctrl ctrlCommit 0;
    _ctrl ctrlSetText(_label + ":");

    _ctrl = _dialog ctrlCreate[[QGVAR(RscText),QGVAR(RscEditUUID)] select _edit, -1, _hostControl];
    _ctrl ctrlSetPosition[_hostWidth / 5, _line * UI_LINE_HEIGHT, _hostWidth / 5 * 4, [UI_LINE_HEIGHT, UI_GRID_H] select _edit];
    _ctrl ctrlSetFontHeight([UI_LINE_HEIGHT, UI_GRID_H] select _edit);
    _ctrl ctrlCommit 0;
    _ctrl ctrlSetText _text;

    if !(isNil "_color") then {
        _ctrl ctrlSetTextColor _color;
    };

    INC(_line);
};

nil;
