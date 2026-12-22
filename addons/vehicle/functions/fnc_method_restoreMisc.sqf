#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_restoreMisc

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

call FUNC(restoreMisc);

nil;
