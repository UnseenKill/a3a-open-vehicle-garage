#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_vehicle_fnc_method_restore

Description:
    Restore the vehicle object from serialized data.

Parameters:
    0: _vehicle - Vehicle object to restore to <OBJECT>

Optional:
    1: _pylonMagazines - Array of pylon magazines to override <ARRAY> (default: [])

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(restore);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

private _pylonMagazines = param[1, [], [[]]];
private _serialized = _self get "_serialized";
private _weaponData = +(_serialized get "weaponry");

if (_pylonMagazines isNotEqualTo []) then {
    if (count(_pylonMagazines) != count (_weaponData get "pylons")) then {
        ERROR_2("Pylon magazines count mismatch when restoring vehicle: expected %1, got %2",count(_weaponData get "pylons"),count _pylonMagazines);
    } else {
        {
            _x set[3, _pylonMagazines select _forEachIndex];
        } forEach (_weaponData get "pylons");
    };
};

_self call["restoreCustomization", [_vehicle, _serialized get "custom"]];
_self call["restoreDamage", [_vehicle, _serialized get "damage"]];
_self call["restoreFuel", [_vehicle, _serialized get "fuel"]];
_self call["restoreInventory", [_vehicle, _serialized get "inventory"]];
_self call["restoreMisc", [_vehicle, _serialized get "misc"]];
_self call["restoreResupply", [_vehicle, _serialized get "cargo"]];
_self call["restoreWeaponry", [_vehicle, _weaponData]];

nil;
