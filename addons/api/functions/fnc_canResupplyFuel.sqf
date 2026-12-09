#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_canResupplyFuel

Description:
    Whether vehicles can be resupplied with fuel from some garaged vehicle.

Parameters:

Optional:

Example:
    (begin example)
    [] call A3OVG_fnc_canResupplyFuel;
    (end example)

Returns:
    <BOOL> True if vehicles can be resupplied with fuel from garaged vehicles.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(canResupplyFuel));

if !assert(!isNil QEGVAR(garage,garage)) exitWith {
    ERROR("Garage system not initialized");
    false;
};

EGVAR(garage,garage) call["canResupplyFuel", []];
