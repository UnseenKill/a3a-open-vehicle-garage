#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_prepareVehicle

Description:
    Place temporary vehicle for customization in Zen Garage

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(prepareVehicle),_dialog);

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);

if !assert(!isNil "_vehicle") exitWith {};

private _vehicleTemp = (_vehicle call["getClassName", []]) createVehicleLocal[0, 0, 1000];
_vehicleTemp enableSimulation false;

if !assert(!isNull _vehicleTemp) exitWith {};

TRACE_2(QFUNC(prepareVehicle),_vehicle,_vehicleTemp);

_vehicle call["setVehicle", [_vehicleTemp]];
_vehicle call["serialize", []];

private _positionProvider = QUOTE(DOUBLES(PREFIX,pp_visual));
private _request = createHashMapFromArray[
    ["uuid", _vehicle call["getUUID", []]],
    ["className", _vehicle call["getClassName", []]],
    ["customization", _dialog getVariable QEGVAR(ui_customize,customization)]
];
private _provider = [_positionProvider, [_request, _vehicle]] call EFUNC(util,new);

if !assert(VALIDATE_OBJECT(_provider,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};

while { dialog } do { closeDialog 2 };

[LLSTRING(PlacementHint)] call EFUNC(ui,showHint);

_provider call["getPositionAsync", [LINKFUNC(onVehiclePlaced)]];

nil;
