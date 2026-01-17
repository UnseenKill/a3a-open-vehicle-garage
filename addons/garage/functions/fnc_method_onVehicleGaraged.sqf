#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_onVehicleGaraged

Description:
    Handle vehicle being garaged.

Parameters:
    0: _vehicle - Vehicle being garaged <HASHMAP>
    1: _player - Player who garaged the vehicle <OBJECT>
    2: _vehicleObject - Vehicle object <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(onVehicleGaraged);

if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_player", nil, [objNull]],
    ["_vehicleObject", nil, [objNull]]
]) exitWith {};

if !assert(VALIDATE_OBJECT(_vehicle,QUOTE(DOUBLES(PREFIX,vehicle)))) exitWith {};
if !assert(!isNull _player) exitWith {};
if !assert(!isNull _vehicleObject) exitWith {};

INFO_3("Vehicle %1 garaged by player %2 (object %3)",_vehicle,_player,_vehicleObject);

_self call["load", []];
_self call["syncAndNotify", []];

nil;
