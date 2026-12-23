#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_resupply

Description:
    Resupply the serialized vehicle data of the given type.

Parameters:
    0: _type - Resupply type <STRING>

Optional:
    1: _fuel - Fuel level to set, 0 to 1 <NUMBER> (default: 1)

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(resupply);

if !assert(params[
    ["_type", nil, [""]]
]) exitWith {};

private _fuel = param[1, 1, [0]];
private _data = _self get "_serialized";

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        _data get "fuel" set["fuel", _fuel];
    };

    case A3OVG_RESUPPLY_REPAIR: {
        _data get "damage" set["damage", 0];
        _data get "damage" get "hitPoints" set[2, _data get "damage" get "hitPoints" select 2 apply { 0 }];
    };

    case A3OVG_RESUPPLY_AMMO: {
        [_data get "weaponry" get "magazines", _data get "weaponry" get "pylons"] call FUNC(resupplyLoadout);
    };
};

nil;
