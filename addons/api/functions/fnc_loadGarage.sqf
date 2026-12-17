#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_loadGarage

Description:
    Load persistent garage data and initialize garage singleton.

Parameters:

Optional:

Example:
    (begin example)
    [] spawn a3ovg_fnc_loadGarage;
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

LOG("Waiting for garage singleton to be created...");
waitUntil { !isNil QEGVAR(garage,garage) };

LOG("Loading garage data...");
EGVAR(garage,garage) call["load", []];
EGVAR(garage,garage) call["sync", []];

[A3OVG_EVENT_GARAGE_LOADED_AFTER] call EFUNC(core,triggerLocalEvent);

nil;
