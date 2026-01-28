#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_canResupply

Description:
    Determine if a garaged vehicle can resupply a given resupply type.

    By default, it checks if resupply in available in general. If provided with
    a vehicle to check, it checks also if that vehicle needs resupply of the
    given type.

Parameters:
    0: _resupplyType - Resupply type to check <STRING>

Optional:
    1: _vehicle - Vehicle to check if resupply is needed <VEHICLE>

Example:
    (begin example)
    _garage call["canResupply", [A3OVG_RESUPPLY_AMMO]];
    _garage call["canResupply", [A3OVG_RESUPPLY_AMMO, _vehicle]];
    (end example)

Returns:
    <BOOL> True if a garaged vehicle can resupply the given type, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(canResupply);

if !assert(params[
    ["_resupplyType", nil, [""]]
]) exitWith { false };

if !(_resupplyType in A3OVG_RESUPPLY_TYPES) exitWith {
    ERROR_1("Invalid resupply type passed to canResupply(): %1",_resupplyType);
    false;
};

private _resupply = _self get "_resupply" get _resupplyType;

if (_resupply get "vehicles" isEqualTo []) exitWith {
    INFO_1("Resupply type %1 is not available in the garage.",_resupplyType);
    false
};

private _vehicle = param[1, nil, [createHashMap]];

if (isNil "_vehicle") exitWith { true };

private _gauge = _vehicle call["getStateGauge", [_resupplyType]];

(_gauge >= 0) && { _gauge < 1 };
