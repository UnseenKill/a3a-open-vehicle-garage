#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_syncAndNotify

Description:
    Sync garage singleton object with clients. Trigger A3OVG_EVENT_GARAGE_CHANGED_AFTER on clients.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(syncAndNotify);
A3OVG_VERIFY_SERVER();

_self call["sync", [true]];

nil;
