#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_util_fnc_isVehicleArmed

Description:
    Determine if a vehicle is armed (has weapons).

Parameters:
    0: _vehicle - Vehicle object <OBJECT>

Optional:

Example:
    (begin example)
    [_vehicle] call A3OVG_util_fnc_isVehicleArmed;
    (end example)

Returns:
    <BOOL> True if vehicle is armed, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(isVehicleArmed),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith { false };
if !assert(!isNull _vehicle) exitWith { false };

magazinesAllTurrets[_vehicle, true] findIf {
    _x params["_magName"];
    // "type" == 0 means it's a weapon, not e.g. a chaff/flare dispenser
    (getNumber(configFile >> "CfgMagazines" >> _magName >> "type") == 0)
} >= 0;
