#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_sync

Description:
    Sync garage singleton object with clients.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(sync);
A3OVG_VERIFY_SERVER();

_self call["generateSyncUUID", []];
publicVariable QGVAR(garage);

nil;
