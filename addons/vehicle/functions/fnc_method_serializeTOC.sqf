#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_serializeTOC

Description:
    Serialize vehicle Table of Contents data.

Parameters:

Optional:

Returns:
    <HASHMAP> - Serialized TOC data

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(serializeTOC);

createHashMapFromArray[
    ["class", _self get "_className"],
    ["category", _self get "_category"],
    ["displayName", _self get "_displayName"],
    ["faction", _self get "_faction"],
    ["resupply", createHashMapFromArray(
        [A3OVG_RESUPPLY_AMMO, A3OVG_RESUPPLY_FUEL, A3OVG_RESUPPLY_REPAIR] apply {
            [_x, _self call["hasResupplyCapability", [_x]]];
        }
    )]
];
