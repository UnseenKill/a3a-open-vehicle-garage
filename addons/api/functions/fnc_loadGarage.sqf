#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_fnc_loadGarage

Description:
    Load persistent garage data and initialize garage singleton.

Parameters:

Optional:

Example:
    (begin example)
    [] call A3OVG_fnc_loadGarage;
    (end example)

Returns:
    Nothing

Environment:
    Server, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(loadGarage));
A3OVG_VERIFY_SERVER();
A3OVG_MAKE_SCHEDULED(FUNCMAIN(loadGarage));

INFO("Waiting for garage singleton to be created...");
waitUntil { !isNil QEGVAR(garage,garage) };

INFO("Loading garage data...");
EGVAR(garage,garage) call["load", []];
EGVAR(garage,garage) call["sync", []];

nil;
