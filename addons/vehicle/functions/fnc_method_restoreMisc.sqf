#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_vehicle_fnc_method_restoreMisc

Description:
    Restore vehicle miscellaneous data from serialized data.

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
METHOD_PREAMBLE(restoreMisc);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

// Backwards compatibility: allow _data to be nil
private _data = param[1, nil, [createHashMap]];

if (isNil "_data") exitWith {};

if (false isNotEqualTo(_data get "plate")) then {
    _vehicle setPlateNumber(_data get "plate");
};

nil;
