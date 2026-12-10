#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_canResupplyRepair

Description:
    Whether vehicles can be repaired by some garaged vehicle.

Parameters:

Optional:

Example:
    (begin example)
    [] call a3ovg_fnc_canResupplyRepair;
    (end example)

Returns:
    <BOOL> True if vehicles can be repaired by garaged vehicles.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(canResupplyRepair));

if !assert(!isNil QEGVAR(garage,garage)) exitWith {
    ERROR("Garage system not initialized");
    false;
};

EGVAR(garage,garage) call["canResupplyRepair", []];
