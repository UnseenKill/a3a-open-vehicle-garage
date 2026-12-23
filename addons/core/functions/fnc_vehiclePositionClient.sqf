#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_vehiclePositionClient

Description:
    Spawn and position selected vehicle.

Parameters:
    0: _positionProvider - Position provider object <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(vehiclePositionClient));
A3OVG_VERIFY_CLIENT();

if !assert(params[
    ["_positionProvider", nil, [createHashMap]]
]) exitWith {};

if !assert(VALIDATE_OBJECT(_positionProvider,QUOTE(DOUBLES(PREFIX,pp_base)))) exitWith {};

[_positionProvider, player] remoteExecCall[QFUNC(vehiclePositionServer), 2];

nil;
