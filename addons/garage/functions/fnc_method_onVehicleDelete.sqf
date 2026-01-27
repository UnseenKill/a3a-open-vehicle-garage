#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_onVehicleDelete

Description:
    Event handler for vehicle deletion from storage.

Parameters:
    0: _uuid - Vehicle UUID <STRING>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(onVehicleDelete);

if !assert(params[
    ["_uuid", nil, [""]]
]) exitWith {};

INFO_1("Vehicle %1 deleted; updating garage TOC",_uuid);

private _toc = _self get "_toc";
_toc deleteAt _uuid;

_self call["calculateResupply", []];
_self call["syncAndNotify", []];

nil;
