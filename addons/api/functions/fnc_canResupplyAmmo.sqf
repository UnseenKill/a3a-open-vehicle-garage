#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_fnc_canResupplyAmmo

Description:
    Whether vehicles can be resupplied with ammunition from some garaged vehicle.

Parameters:

Optional:

Example:
    (begin example)
    [] call A3OVG_fnc_canResupplyAmmo;
    (end example)

Returns:
    <BOOL> True if vehicles can be resupplied with ammunition from garaged vehicles.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(canResupplyAmmo));

if !assert(!isNil QEGVAR(garage,garage)) exitWith {
    ERROR("Garage system not initialized");
    false;
};

EGVAR(garage,garage) call["canResupplyAmmo", []];
