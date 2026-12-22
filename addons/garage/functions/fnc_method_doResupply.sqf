#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_doResupply

Description:
    Perform resupply on the given vehicle.

Parameters:
    0: _stock - resupply stock hashmap <HASHMAP>
    1: _type - resupply type <STRING>
    2: _updates - hashmap w/ UUIDs of changed vehicles <HASHMAP>
    3: _vehicle - vehicle to resupply <VEHICLE,OBJECT>

Optional:

Returns:
    <BOOL> - Whether the resupply was successful

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(doResupply);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_stock", nil, [createHashMap]],
    ["_type", nil, [""]],
    ["_updates", nil, [createHashMap]],
    ["_vehicle", nil, [createHashMap, objNull]]
]) exitWith {false};

TRACE_2(QFUNC(method_doResupply),_stock,_type);
A3OVG_GET_CONFIG(_config);

private _consumption = if (_stock get "vanilla") then {
    [_config >> "Garage" >> "Resupply" >> "VanillaConsumption" >> _type, "NUMBER", -1] call CBA_fnc_getConfigEntry;
} else {
    -1;
};

if (_consumption < 0) exitWith {
    WARNING_2("Cannot resupply vehicle %1: unknown consumption for type %2",_vehicle,_type);
    false;
};

private _isRealVehicle = (_vehicle isEqualType objNull);
private _data = if (_isRealVehicle) then[{ nil }, { _vehicle get "_serialized" }];

TRACE_2(QFUNC(method_doResupply),_isRealVehicle,_vehicle);

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        if (_isRealVehicle) then {
            [_vehicle, 1] remoteExecCall["setFuel", _vehicle];
        } else {
            _data get "fuel" set["fuel", 1];
        };
    };

    case A3OVG_RESUPPLY_REPAIR: {
        if (_isRealVehicle) then {
            [_vehicle, 0] remoteExecCall["setDamage", _vehicle];
        } else {
            _data get "damage" set["damage", 0];
            _data get "damage" get "hitPoints" set[2, _data get "damage" get "hitPoints" select 2 apply { 0 }];
        };
    };

    case A3OVG_RESUPPLY_AMMO: {
        private _loadout = if (_isRealVehicle) then {
            [magazinesAllTurrets _vehicle, getAllPylonsInfo _vehicle];
        } else {
            [_data get "weaponry" get "magazines", _data get "weaponry" get "pylons"];
        };

        _loadout params["_magazines","_pylons"];

        {
            _x params["_className","","_count"];
            _magazines select _foreachIndex set[2, getNumber(configFile >> "CfgMagazines" >> _className >> "count")];
        } forEach _magazines;

        {
            _x params["","","","_className","_count"];
            _pylons select _foreachIndex set[4, getNumber(configFile >> "CfgMagazines" >> _className >> "count")];
        } forEach _pylons;

        if (_isRealVehicle) then {
            [_vehicle, createHashMapFromArray[
                ["magazines", _magazines],
                ["pylons", _pylons]
            ]] call EFUNC(vehicle,restoreWeaponry);
        };
    };
};

if !(_isRealVehicle) then {
    _updates set[_vehicle call["getUUID", []], _vehicle];
};

true;
