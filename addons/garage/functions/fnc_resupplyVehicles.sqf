#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_resupplyVehicles

Description:
    Server-side handler to resupply vehicles with given resupply type in the garage.

Parameters:
    0: _resupplyType - The type of resupply (refuel/rearm/repair) <STRING>
    1: _vehicleUUIDs - The UUIDs of vehicles to be resupplied <ARRAY> (of STRING)
    2: _responseKey - The missionNamespace variable key to store the response <STRING>
    3: _responseRecipient - The player ID to send the response to <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(resupplyVehicles),_this);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_resupplyType", nil, [""]],
    ["_vehicles", nil, [[]]],
    ["_responseKey", nil, [""]],
    ["_responseRecipient", nil, [0]]
]) exitWith {};

private _resupply = GVAR(garage) call["getResupply", [_resupplyType]];
private _updates = createHashMap;

if !assert(!isNil "_resupply") exitWith {};

// Convert UUIDs to vehicle objects
_resupply set["vehicles", _resupply get "vehicles" apply {
    [_x] call EFUNC(vehicle,load);
}];

_vehicles apply {
    private _vehicleUUID = _x;
    private _vehicle = if (_vehicleUUID isEqualType "") then {
        [_vehicleUUID] call EFUNC(vehicle,load);
    } else {
        _x;
    };

    if !isNil "_vehicle" then {
        if (GVAR(garage) call["doResupply", [_resupply, _resupplyType, _updates, _vehicle]]) then {
            /* okay */
        };
    };
};

missionNamespace setVariable[_responseKey, _updates, _responseRecipient];

_updates apply {
    _y call["write", [false]];
    [A3OVG_EVENT_UI_VEHICLE_DATACHANGED, [_y]] call EFUNC(util,broadcastEvent);
};

nil;
