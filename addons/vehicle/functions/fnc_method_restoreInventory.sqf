#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_restoreInventory

Description:
    Restore vehicle inventory from serialized data.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>

Optional:
    1: _data - serialized data <HASHMAP>

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(restoreInventory);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

clearBackpackCargoGlobal _vehicle;
clearWeaponCargoGlobal _vehicle;
clearMagazineCargoGlobal _vehicle;
clearItemCargoGlobal _vehicle;

private _data = param[1, nil, [createHashMap]];
if (isNil "_data") exitWith {}; // feature might not be used

[_vehicle, _data] call FUNC(restoreInventory);

nil;
