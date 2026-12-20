#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_onVehiclePlaced

Description:
    Callback triggered when a vehicle is placed for editing

Parameters:
    0: _pp - Placement provider <HASHMAPOBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onVehiclePlaced),_this);

if !assert(params[
    ["_pp", nil, [createHashMap]]
]) exitWith {};
if !assert(VALIDATE_OBJECT(_pp,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};

private _position = _pp call["getPosition", []];
private _vdup = _pp call["getVectorDirAndUp", []];
private _request = _pp call["getRequest", []];
private _className = _request get "className";
private _customization = _request get "customization";

TRACE_4(QFUNC(onVehiclePlaced),_position,_vdup,_className,_customization);

private _vehicle = _className createVehicleLocal[0,0,1000];
_vehicle enableSimulation false;
([_vehicle] + _customization) call BIS_fnc_initVehicle;

_vehicle setPosATL _position;
_vehicle setVectorDirAndUp _vdup;

[_vehicle, LINKFUNC(onVehicleCustomized), [_request]] call FUNC(openZenGarage);

nil;
