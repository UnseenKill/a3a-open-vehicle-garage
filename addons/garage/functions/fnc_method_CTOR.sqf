#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_CTOR

Description:
    Constructor method for garage object.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(CTOR);

_self call["generateSyncUUID", []];

nil;
