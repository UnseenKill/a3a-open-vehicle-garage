#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_hasResupplyCapability

Description:
    Check if the vehicle has a certain resupply capability.

Parameters:
    0: _resupplyType - type of resupply capability to check <STRING>

Optional:

Example:
    (begin example)
    _vehicle call["hasResupplyCapability", [A3OVG_RESUPPLY_FUEL]];
    (end example)

Returns:
    <BOOL> - true if vehicle has the resupply capability, false otherwise

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(hasResupplyCapability);

if !assert(params[
    ["_resupplyType", nil, [""]]
]) exitWith { false };

private _serialized = _self get "_serialized";
private _resupplyData = _serialized get "resupply";

switch _resupplyType do {
    case A3OVG_RESUPPLY_AMMO: {
        if A3OVG_HAVE_ACE() then {
            (-1 isNotEqualTo(_resupplyData get A3OVG_RESUPPLY_AMMO get "aceCurrent"));
        } else {
            (-1 isNotEqualTo(_resupplyData get A3OVG_RESUPPLY_AMMO get "cargo"));
        };
    };
    case A3OVG_RESUPPLY_FUEL: {
        if A3OVG_HAVE_ACE() then {
            (-1 isNotEqualTo(_resupplyData get A3OVG_RESUPPLY_FUEL get "aceCurrent"));
        } else {
            (-1 isNotEqualTo(_resupplyData get A3OVG_RESUPPLY_FUEL get "cargo"));
        };
    };
    case A3OVG_RESUPPLY_REPAIR: {
        (-1 isNotEqualTo(_resupplyData get A3OVG_RESUPPLY_REPAIR get "cargo"));
    };
    default {
        ERROR_1("unknown resupply type: %1",_resupplyType);
        false;
    };
};
