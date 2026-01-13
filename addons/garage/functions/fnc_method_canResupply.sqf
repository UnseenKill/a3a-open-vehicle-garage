#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_canResupply

Description:
    Determine if a garaged vehicle can resupply a given resupply type.

Parameters:
    0: _resupply - Resupply type to check <STRING>

Optional:

Example:
    (begin example)
    _garage call["canResupply", [A3OVG_RESUPPLY_AMMO]];
    (end example)

Returns:
    <BOOL> True if a garaged vehicle can resupply the given type, false otherwise.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(canResupply);

false;
