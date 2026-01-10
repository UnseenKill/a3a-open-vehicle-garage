#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_vehicle_fnc_method_serializeTOC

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
    ["resupply", createHashMapFromArray[
        ["ammo", _self call["hasResupplyCapability", [A3OVG_RESUPPLY_AMMO]]],
        ["fuel", _self call["hasResupplyCapability", [A3OVG_RESUPPLY_FUEL]]],
        ["repair", _self call["hasResupplyCapability", [A3OVG_RESUPPLY_REPAIR]]]
    ]]
];
