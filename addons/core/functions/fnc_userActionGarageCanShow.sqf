#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_userActionGarageCanShow

Description:
    Determines whether the "Garage vehicle" user action can be shown for a
    given vehicle and player

Parameters:
    0: _object - Garage object for which the action is to be shown <OBJECT>
    1: _player - Player to which action is to be shown <OBJECT>

Optional:

Returns:
    <BOOL> True if the action can be shown, false otherwise

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
if !assert(params[
    ["_object", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith { false };
if !assert(!isNull _player) exitWith { false };
if !assert(!isNull _object) exitWith { false };

private _radius = _object getVariable[QGVAR(userActionGarageVehicleRadius), 50];

(isNull objectParent _player) && { !([_player] call EFUNC(util,playerIsIncapacitated)) } &&
{ GVAR(garageObjects) findIf { (_x distance _player) <= _radius } != -1 } &&
{ isNil { ["canVehicleGarage", [_object, _player]] call FUNC(runCallback) } };
