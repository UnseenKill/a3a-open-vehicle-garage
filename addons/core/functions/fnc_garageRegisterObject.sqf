#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_garageRegisterObject

Description:
    Register an object as an interactable garage

Parameters:
    0: _object - Garage object to register <OBJECT>

Optional:

Example:
    (begin example)
    [object1] call a3ovg_core_fnc_garageRegisterObject;
    (end example)

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(MAIN(garageRegisterObject)),_this);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_object", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

if (_object in GVAR(garageObjects)) exitWith {};

_object setVariable[QGVAR(ehMPKilled), _object addMPEventHandler["MPKilled", {
    if isServer exitWith { /* dupe LINKFUNC lint */ call FUNC(garageUnregisterObject) };
}]];

_object setVariable[QGVAR(ehDeleted), _object addEventHandler["Deleted", LINKFUNC(garageUnregisterObject)]];

GVAR(garageObjects) pushBackUnique _object;
publicVariable QGVAR(garageObjects);

nil;
