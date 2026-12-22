#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_vehiclePositionServer

Description:
    Spawn and position selected vehicle.

Parameters:
    0: _positionProvider - Position provider object <HASHMAP>
    1: _player - Player object <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(vehiclePositionServer));
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_positionProvider", nil, [createHashMap]],
    ["_player", nil, [objNull]]
]) exitWith {};

if !assert(VALIDATE_OBJECT(_positionProvider,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};
if !assert(!isNull _player) exitWith {};

private _vehicle = _positionProvider call["getVehicle", []];
private _position = _positionProvider call["getPosition", []];
private _request = _positionProvider call["getRequest", []];
private _vectorDirAndUp = _positionProvider call["getVectorDirAndUp", []];
private _className = _vehicle call["getClassName", []];

LOG_2("Received vehicle position request; type=%1, position=%2",_className,_position);

private _object = _className createVehicle[0,0,1000];
private _pylonMagazines = _request get "pylons";

try {
    if !assert(!isNull _object) then { throw "Vehicle creation returned null object." };

    [A3OVG_EVENT_VEHICLE_PLACED_BEFORE, [_vehicle, _request, _object, _player]] call EFUNC(core,triggerGlobalEvent);
    _vehicle call["restore", [_object, RETNIL(_pylonMagazines)]];
    _object setVariable[QGVAR(displayName), _vehicle call["getDisplayName", []], true];
    _object setVectorDirAndUp _vectorDirAndUp;
    _object setPosATL _position;
    _vehicle call["delete", []];
    [A3OVG_EVENT_VEHICLE_PLACED_AFTER, [_request, _object, _player]] call EFUNC(core,triggerGlobalEvent);
} catch {
    if !(isNull _object) then {
        deleteVehicle _object;
    };

    ERROR_2("Failed to create vehicle of type %1: %2",_className,_exception);
};

[_vehicle call["getUUID", []], objNull] call FUNC(setMutex);

nil;
