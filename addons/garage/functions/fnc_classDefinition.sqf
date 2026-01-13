#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_classDefinition

Description:
    Return garage OO class definition.

Parameters:

Optional:

Example:

Returns:
    <HASHMAP> - Garage class definition

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
createHashMapFromArray[
    ["#type", QADDON],
    ["#flags", ["sealead", "unscheduled"]],

    // Properties


    // Methods

    /**
     * CTOR() -> Nothing
     *
     * Constructor method for garage object.
     */
    METHOD_DEFINE_NAME(#create,CTOR),

    /**
     * canResupplyAmmo() -> Bool
     *
     * Determine if a garaged vehicle can resupply ammunition.
     */
    METHOD_DEFINE_BODY(canResupplyAmmo,{ [ARR_2(_self,[A3OVG_RESUPPLY_AMMO])] call FUNC(method_canResupply) }),

    /**
     * canResupplyFuel() -> Bool
     *
     * Determine if a garaged vehicle can resupply fuel.
     */
    METHOD_DEFINE_BODY(canResupplyFuel,{ [ARR_2(_self,[A3OVG_RESUPPLY_FUEL])] call FUNC(method_canResupply) }),

    /**
     * canResupplyRepair() -> Bool
     *
     * Determine if a garaged vehicle can repair vehicles.
     */
    METHOD_DEFINE_BODY(canResupplyRepair,{ [ARR_2(_self,[A3OVG_RESUPPLY_REPAIR])] call FUNC(method_canResupply) }),

    METHOD_DEFINE(load),

    /**
     * sync() -> Nothing
     *
     * Sync garage singleton object with clients.
     */
    METHOD_DEFINE(sync)
];
