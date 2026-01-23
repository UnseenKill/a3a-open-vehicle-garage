#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_getResupply

Description:
    Get resupply status

Parameters:
    0: _type - Resupply type <STRING>

Optional:

Returns:
    <HASHMAP> - Resupply status for specified type (see class def for structure)

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getResupply);

if !assert(params[
    ["_type", nil, [""]]
]) exitWith {};

if !(_type in (_self get "_resupply")) exitWith {
    ERROR_1("Resupply type %1 not found in garage resupply data.",_type);
};

+(_self get "_resupply" get _type);
