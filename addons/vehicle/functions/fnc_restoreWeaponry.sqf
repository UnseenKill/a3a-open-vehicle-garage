#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_restoreWeaponry

Description:
    Restore vehicle weaponry from serialized data.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _data - serialized data <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(restoreWeaponry),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_data", nil, [createHashMap]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

private _weaponsPilot = getArray(configOf _vehicle >> "weapons");

getAllPylonsInfo _vehicle apply {
    _x params["_index", "_name", "_turret", "_magazine", "_count"];
    _vehicle weaponsTurret _turret 
        select { !(_x in _weaponsPilot) }
        apply { [_vehicle, [_x, _turret]] remoteExecCall["removeWeaponTurret", _vehicle] };
    [_vehicle, [_name, "", true, _turret]] remoteExecCall["setPylonLoadout", _vehicle];
};

private _turretsReset = [];
_data get "magazines" apply {
    _x params["_magazine", "_turret", "_count"];
    TRACE_3(QFUNC(restoreWeaponry),_magazine,_count,_turret);

    if !(_turret in _turretsReset) then {
        [_vehicle, _turret] remoteExecCall["removeAllMagazinesTurret", _vehicle];
        _turretsReset pushBack _turret;
    };

    [_vehicle, [_magazine, _turret, _count]] remoteExecCall["addMagazineTurret", _vehicle];
};

_data get "pylons" apply {
    _x params["_index", "_name", "_turret", "_magazine", "_count"];
    TRACE_5(QFUNC(restoreWeaponry),_index,_name,_turret,_magazine,_count);

    if (_count >= 0) then {
        [_vehicle, [_index, _magazine, true, _turret]] remoteExecCall["setPylonLoadout", _vehicle];
        [_vehicle, [_index, _count]] remoteExecCall["setAmmoOnPylon", _vehicle];
    };
};

nil;
