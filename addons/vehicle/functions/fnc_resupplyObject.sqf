#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_resupplyObject

Description:
    Resupply a live vehicle object of the given type. Changes are sent to the owner.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _type - Resupply type <STRING>

Optional:
    2: _fuel - Fuel level to set, 0 to 1 <NUMBER> (default: 1)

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

private _fuel = param[2, 1, [0]];

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        [_vehicle, _fuel] remoteExecCall["setFuel", _vehicle];
    };

    case A3OVG_RESUPPLY_REPAIR: {
        [_vehicle, 0] remoteExecCall["setDamage", _vehicle];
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
