#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_doResupply

Description:
    Perform resupply on the given vehicle.

    Fuel is drawn from the stock vehicles in order, and changed stock vehicles
    are added to _updates. Stock is in liters with ACE, cargo fraction otherwise.

Parameters:
    0: _stock - resupply stock hashmap (from: getSupply) <HASHMAP>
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

private _isRealVehicle = (_vehicle isEqualType objNull);
private _data = nil;
private _rawConsumption = nil;
private _rawConsumptionLiters = nil;

if !(_isRealVehicle) then {
    _data = _vehicle get "_serialized";
};

TRACE_2(QFUNC(method_doResupply),_isRealVehicle,_vehicle);

switch _type do {
    case A3OVG_RESUPPLY_FUEL: {
        private _currentFuel = if (_isRealVehicle) then { fuel _vehicle } else { _data get "fuel" get "fuel" };
        _rawConsumption = 1 - _currentFuel;

        // Amount to draw from the stock, in the stock's unit (cargo fraction or liters)
        private _required = if (_stock get "vanilla") then {
            [_config >> "Garage" >> "Resupply" >> "VanillaConsumption" >> _type, "NUMBER", -1] call CBA_fnc_getConfigEntry;
        } else {
            private _vehicleConfig = if (_isRealVehicle) then {
                configOf _vehicle
            } else {
                configFile >> "CfgVehicles" >> (_vehicle get "_className")
            };

            // Same tank capacity lookup as ACE refuel, which falls back to the vanilla value
            private _capacity = getNumber(_vehicleConfig >> "ace_refuel_fuelCapacity");
            if (_capacity == 0) then {
                _capacity = getNumber(_vehicleConfig >> "fuelCapacity");
            };

            _rawConsumptionLiters = if (_capacity > 0) then { _rawConsumption * _capacity } else { -1 };
            _rawConsumptionLiters;
        };

        if (_required < 0) then {
            WARNING_2("Cannot resupply vehicle %1: unknown consumption for type %2",_vehicle,_type);
        } else {
            // Drain the stock vehicles in order until the target is covered or the stock is empty
            private _stockKey = ["aceCurrent", "cargo"] select (_stock get "vanilla");
            private _remaining = _required;
            private _drawn = 0;

            if (_rawConsumption > 0) then {
                values(_stock get "vehicles") apply {
                    private _fuelData = _x get "_serialized" get "resupply" get A3OVG_RESUPPLY_FUEL;
                    private _available = _fuelData get _stockKey;
                    private _taken = (_remaining min _available) max 0;

                    if (_taken > 0) then {
                        _fuelData set[_stockKey, _available - _taken];
                        _remaining = _remaining - _taken;
                        _drawn = _drawn + _taken;
                        _updates set[_x call["getUUID", []], _x];
                    };
                };
            };

            _stock set["current", (_stock get "current") - _drawn];

            private _newFuel = if (_drawn >= _required) then { 1 } else { _currentFuel + (1 - _currentFuel) * _drawn / _required };

            if (_isRealVehicle) then {
                [_vehicle, _newFuel] remoteExecCall["setFuel", _vehicle];
            } else {
                _data get "fuel" set["fuel", _newFuel];
            };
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
