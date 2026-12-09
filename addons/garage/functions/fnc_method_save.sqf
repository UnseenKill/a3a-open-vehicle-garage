#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_save

Description:
    Save garage data to storage.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Both, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(save);

if (!isServer && hasInterface) exitWith {
    [A3OVG_EVENT_GARAGE_COMMIT_CHANGES] call CBA_fnc_serverEvent;
};

A3OVG_VERIFY_SERVER();

private _storage = [] call EFUNC(core,getStorage);
_storage call["commit", [true]];

nil;
