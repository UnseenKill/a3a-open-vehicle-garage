#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_sync

Description:
    Sync garage singleton object with clients.

Parameters:

Optional:
    0: _signalClients - Trigger A3OVG_EVENT_GARAGE_CHANGED_AFTER on clients <BOOL> (default: false)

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

if (param[0, false, [true]]) then {
    [A3OVG_EVENT_GARAGE_CHANGED_AFTER, []] call EFUNC(core,triggerGlobalEvent);
};

nil;
