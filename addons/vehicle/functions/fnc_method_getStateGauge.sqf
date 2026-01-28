#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_vehicle_fnc_method_getStateGauge

Description:
    Get vehicle state gauge information (ammo/fuel/damage) [0-1].

Parameters:
    0: _supplyType - Type of supply <STRING>

Optional:

Returns:
    <NUMBER> Gauge value between 0 and 1, -1 if unavailable for vehicle.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getStateGauge);

if !assert(params[
    ["_supplyType", nil, [""]]
]) exitWith { -1 };

switch _supplyType do {
    case A3OVG_RESUPPLY_AMMO: {
        if !(_self get "_isArmed") exitWith { -1 };

        private _magazines = _self get "_serialized" get "weaponry" get "magazines";
        private _totalRoundsMags = 0;
        private _countRoundMags = 0;

        _magazines apply {
            _x params["_magazineName","","_ammoCount"];
            _totalRoundsMags = _totalRoundsMags + getNumber(configFile >> "CfgMagazines" >> _magazineName >> "count");
            _countRoundMags = _countRoundMags + _ammoCount;
        };

        if (_totalRoundsMags > 0) then {
            _countRoundMags / _totalRoundsMags;
        } else {
            0;
        };
    };

    case A3OVG_RESUPPLY_FUEL: {
        if !([_self get "_className"] call EFUNC(util,vehicleCanTakeFuel)) exitWith { -1 };

        _self get "_serialized" get "fuel" get "fuel";
    };

    case A3OVG_RESUPPLY_REPAIR: {
        if !([_self get "_className"] call EFUNC(util,vehicleCanTakeRepairs)) exitWith { -1 };
        1 - (_self get "_serialized" get "damage" get "damage");
    };

    default {
        ERROR_1("Invalid supply type passed to getStateGauge(): %1",_supplyType);
        -1;
    };
};
