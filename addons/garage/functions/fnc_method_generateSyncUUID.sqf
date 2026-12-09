#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_generateSyncUUID

Description:
    Generate a new server-side synchronization UUID for the garage object.
    Clients are to consider themselves stale until their local UUID matches
    the server's UUID.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(generateSyncUUID);
A3OVG_VERIFY_SERVER();

private _uuid = [] call CBA_fnc_createUUID;
_self set["_syncUUID", _uuid];

GVAR(syncUUID) = _uuid;
publicVariable QGVAR(syncUUID);

nil;
