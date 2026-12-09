#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_isStale

Description:
    Determine if the garage object is stale on the client by comparing the
    local sync UUID with the server's sync UUID.

Parameters:

Optional:

Returns:
    <BOOL> - True if stale, false otherwise

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(isStale);

if (isServer) exitWith { false };

(_self get "_syncUUID" isNotEqualTo GVAR(syncUUID));
