#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_garageUnregisterObject

Description:
    Unregister an object as an interactable garage

Parameters:
    0: _object - Garage object to unregister <OBJECT>

Optional:

Example:
    (begin example)
    [object1] call A3OVG_core_fnc_garageUnregisterObject;
    (end example)

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(garageUnregisterObject),_this);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_object", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

if !(isNil { _object getVariable QGVAR(ehMPKilled) }) then {
    _object removeMPEventHandler["MPKilled", _object getVariable QGVAR(ehMPKilled)];
    _object setVariable[QGVAR(ehMPKilled), nil];
};

// Overkill?
if !(isNil { _object getVariable QGVAR(ehDeleted) }) then {
    _object removeEventHandler["Deleted", _object getVariable QGVAR(ehDeleted)];
    _object setVariable[QGVAR(ehDeleted), nil];
};

GVAR(garageObjects) = GVAR(garageObjects) - [_object];
publicVariable QGVAR(garageObjects);

nil;
