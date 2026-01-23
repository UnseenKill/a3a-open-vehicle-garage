#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_util_fnc_vehicleCanShowPlates

Description:
    Determine if a vehicle's model can show license plates.

Parameters:
    0: _vehicle - Vehicle to probe <OBJECT,STRING>

Optional:

Example:
    (begin example)
    _canShowPlates = [_vehicle] call A3OVG_util_fnc_vehicleCanShowPlates;
    (end example)

Returns:
    <BOOL> True if the vehicle can show license plates, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(vehicleCanShowPlates),_this);

if !assert(params[
    ["_vehicle", nil, [objNull, ""]]
]) exitWith { false };
if ((_vehicle isEqualType objNull) && { !assert(!isNull _vehicle) }) exitWith { false };

private _config = if (_vehicle isEqualType objNull) then {
    configOf _vehicle;
} else {
    configFile >> "CfgVehicles" >> _vehicle;
};

if !assert(isClass _config) exitWith { false };

isText(_config >> "PlateInfos" >> "name");
