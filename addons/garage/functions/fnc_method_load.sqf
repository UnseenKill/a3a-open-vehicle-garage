#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_load

Description:
    Load garage data from storage.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(load);
A3OVG_VERIFY_SERVER();

private _storage = [] call EFUNC(core,getStorage);
private _toc = _storage call["getVehicleTOC", []];

_self set["_toc", _toc];

_self call["calculateResupply", []];
_self call["sync", []];

nil;
