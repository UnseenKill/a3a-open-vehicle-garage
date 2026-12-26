#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_garageServer

Description:
    Server-side handling of putting vehicle into garage.

Parameters:
    0: _vehicles - Vehicles to put into garage <ARRAY>
    1: _player - Player parking the vehicle <OBJECT>

Optional:

Example:
    (begin example)
    [[_vehicle1, _vehicle2], _player] call a3ovg_vehicle_fnc_garageServer;
    (end example)

Returns:
    <ARRAY> - Array of vehicle hashmap objects successfully put into garage

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(garageServer));
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_vehicles", nil, [[]]],
    ["_player", nil, [objNull]]
]) exitWith {[]};

_vehicles apply {
    private _vehicleObject = _x;

    if !assert(!isNull _vehicleObject) then { continueWith objNull };
    if !(isNull attachedTo _vehicleObject) then {
        detach _vehicleObject;
    };

    INFO_2("Parking vehicle %1 for player %2",_vehicleObject,_player);
    
    private _canStore = [A3OVG_EVENT_VEHICLE_GARAGE_BEFORE, [_vehicleObject, _player]] call EFUNC(core,triggerResultEvent);
    if (!isNil "_canStore" && {!_canStore}) then { continueWith objNull }; // if some handler explicitly denies storing this vehicle (returns false), we skip storing it. Otherwise, continue.

    private _vehicle = [_vehicleObject] call FUNC(new);

    INFO_1("New vehicle UUID: %1",_vehicle call[ARR_2("getUUID",[])]);

    if !(isNil { _vehicleObject getVariable QEGVAR(core,displayName) }) then {
        _vehicle call["setDisplayName", [_vehicleObject getVariable QEGVAR(core,displayName)]];
        INFO_2("Vehicle UUID %1: retained old display name ""%2""",_vehicle call[ARR_2("getUUID",[])],_vehicle call[ARR_2("getDisplayName",[])]);
    };

    _vehicle call["setOwner", [_player]];
    _vehicle call["setFaction", [[side _player, sideUnknown] select isNull _player]];

    private _message = if !(_vehicle call["write", []]) then {
        [A3OVG_EVENT_VEHICLE_GARAGE_FAILED, [_vehicle, _player, _vehicleObject]] call EFUNC(core,triggerLocalEvent);
        ECSTRING(UI,VehicleGarageFailure);
    } else {
        [A3OVG_EVENT_VEHICLE_GARAGE_AFTER, [_vehicle, _player, _vehicleObject]] call EFUNC(core,triggerLocalEvent);
        deleteVehicle _vehicleObject;
        ECSTRING(UI,VehicleGarageSuccess);
    };

    if !(isNull _player) then {
        [_message, _vehicle call["getDisplayName", []]] remoteExecCall[QEFUNC(ui,showHint), owner _player];
    };

    _vehicle;
};
