#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_getFaction

Description:
    Get the faction of the vehicle.

Parameters:

Optional:

Returns:
    <SIDE> - The faction of the vehicle

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(method_getFaction);

switch(_self get "_faction") do {
    case "west": { west };
    case "east": { east };
    case "independent": { independent };
    case "civilian": { civilian };
    default { sideUnknown }
};
