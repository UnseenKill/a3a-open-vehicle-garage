#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_vehicle_fnc_method_getResupplyGauge

Description:
    Get resupply gauge information for a specific supply type.

Parameters:
    0: _supplyType - Type of resupply <STRING>

Optional:

Example:
    (begin example)
    private _gauge = _vehicle call["getResupplyGauge", [A3OVG_RESUPPLY_AMMO]];

    _gauge params [["_current", 0], ["_max", 0], ["_isVanilla", true]];
    (end example)

Returns:
    <BOOL> false if resupply type is unavailable
    <ARRAY> [current amount, max amount, isVanilla boolean]
        isVanilla - true if using vanilla cargo system, false if using ACE

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getResupplyGauge);

if !assert(params[
    ["_supplyType", nil, [""]]
]) exitWith { false };

if !(_self call["hasResupplyCapability", [_supplyType]]) exitWith { false };

private _serialized = _self get "_serialized";
private _resupplyData = _serialized get "cargo";

switch _supplyType do {
    case A3OVG_RESUPPLY_AMMO: {
        if (_resupplyData get "rearm" get "aceCurrent" isNotEqualTo -1) then {
            [_resupplyData get "rearm" get "aceCurrent", _resupplyData get "rearm" get "aceMax", false];
        } else {
            [_resupplyData get "rearm" get "cargo", 1, true];
        };
    };

    case A3OVG_RESUPPLY_FUEL: {
        if (_resupplyData get "refuel" get "aceCurrent" isNotEqualTo -1) then {
            [_resupplyData get "refuel" get "aceCurrent", _resupplyData get "refuel" get "aceMax", false];
        } else {
            [_resupplyData get "refuel" get "cargo", 1, true];
        };
    };

    case A3OVG_RESUPPLY_REPAIR: {
        [_resupplyData get "repair" get "cargo", 1, true];
    };

    default {
        ERROR_1("Unknown resupply type: %1",_supplyType);
        false;
    };
};
