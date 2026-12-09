#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_simple_fnc_method_hydrateVehicle

Description:
    Simple provider has no vehicle object; nothing to hydrate.

Parameters:
    0: _vehicle - Vehicle object to hydrate <OBJECT>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(hydrateVehicle);

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};

nil;
