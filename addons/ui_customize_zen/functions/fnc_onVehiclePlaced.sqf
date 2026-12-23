#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_onVehiclePlaced

Description:
    Callback triggered when a vehicle is placed for editing

Parameters:
    0: _positionProvider - Placement provider <HASHMAPOBJECT>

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
    ["_positionProvider", nil, [createHashMap]]
]) exitWith {};
if !assert(VALIDATE_OBJECT(_positionProvider,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};

private _position = _positionProvider call["getPosition", []];
private _vectorDirAndUp = _positionProvider call["getVectorDirAndUp", []];
private _request = _positionProvider call["getRequest", []];
private _className = _request get "className";
private _customization = _request get "customization";

TRACE_4(QFUNC(onVehiclePlaced),_position,_vectorDirAndUp,_className,_customization);

private _vehicle = _className createVehicleLocal[0,0,1000];
_vehicle enableSimulation false;
([_vehicle] + _customization) call BIS_fnc_initVehicle;

_vehicle setPosATL _position;
_vehicle setVectorDirAndUp _vectorDirAndUp;

[_vehicle, LINKFUNC(onVehicleCustomized), [_request]] call FUNC(openZenGarage);

nil;
