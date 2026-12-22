#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_resupplyObject

Description:
    Resupply a live vehicle object of the given type.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _type - Resupply type <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_2(QFUNC(resupplyObject),_vehicle,_type);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_type", nil, [""]]
]) exitWith {};

_vehicle setOwner 2;

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        _vehicle setFuel 1;
    };

    case A3OVG_RESUPPLY_REPAIR: {
        _vehicle setDamage 0;
    };

    case A3OVG_RESUPPLY_AMMO: {
        private _loadout = [magazinesAllTurrets _vehicle, getAllPylonsInfo _vehicle];
        _loadout params["_magazines","_pylons"];

        [_magazines, _pylons] call FUNC(resupplyLoadout);

        [_vehicle, createHashMapFromArray[
            ["magazines", _magazines],
            ["pylons", _pylons]
        ]] call FUNC(restoreWeaponry);
    };
};

nil;
