#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_resupplyVehicles

Description:
    Server-side handler to resupply vehicles with given resupply type in the garage.

Parameters:
    0: _resupplyType - The type of resupply (refuel/rearm/repair) <STRING>
    1: _vehiclesToSupply - The UUIDs/objects of vehicles to be resupplied <ARRAY> (of STRING or OBJECT)

Optional:
    2: _responseKey - The missionNamespace variable key to store the response <STRING>
    3: _responseRecipient - The player ID to send the response to <NUMBER>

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
    ["_vehiclesToSupply", nil, [[]]]
]) exitWith {};

private _resupply = GVAR(garage) call["getResupply", [_resupplyType]];
private _updates = createHashMap;
private _responseKey = param[2, nil, [""]];
private _responseRecipient = param[3, nil, [0]];

if !assert(!isNil "_resupply") exitWith {};

// Convert UUIDs to vehicle objects
_resupply set["vehicles", createHashMapFromArray(_resupply get "vehicles" apply {
    [_x, [_x] call EFUNC(vehicle,load)];
})];

_vehiclesToSupply apply {
    private _vehicleUUID = _x;
    private _vehicle = if (_vehicleUUID isEqualType "") then {
        // Reuse the stock instance if it is one, a second instance would overwrite its changes in _updates
        if (_vehicleUUID in (_resupply get "vehicles")) then {
            _resupply get "vehicles" get _vehicleUUID;
        } else {
            [_vehicleUUID] call EFUNC(vehicle,load);
        };
    } else {
        _vehicleUUID;
    };

    if (isNil "_vehicle") then { continue };

    GVAR(garage) call["doResupply", [_resupply, _resupplyType, _updates, _vehicle]];
};

if !(isNil "_responseKey") then {
    missionNamespace setVariable[_responseKey, _updates, _responseRecipient];
};

_updates apply {
    _y call["write", [false]];
    [A3OVG_EVENT_VEHICLE_DATA_CHANGED, [_y]] call EFUNC(util,broadcastEvent);
};

nil;
