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
    ["_resupply", nil],
    ["_syncUUID", nil],
    ["_toc", nil],

    // Methods

    /**
     * CTOR() -> Nothing
     *
     * Constructor method for garage object.
     */
    METHOD_DEFINE_NAME(#create,CTOR),

    /**
     * toString() -> String
     */
    METHOD_DEFINE_NAME(#str,toString),

    /**
     * calculateResupply() -> Nothing
     *
     * Calculate resupply status
     */
    METHOD_DEFINE(calculateResupply),

    /**
     * canResupply(String type[, Vehicle vehicle]) -> Bool
     *
     * Determine if any garaged vehicle provides `type` resupply.
     */
    METHOD_DEFINE(canResupply),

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

    /**
     * doResupply(Hashmap stock, String type, Vehicle vehicle) -> Bool
     *
     * Perform resupply on the given vehicle.
     */
    METHOD_DEFINE(doResupply),

    /**
     * generateSyncUUID() -> Nothing     
     *
     * Generate a new server-side synchronization UUID for the garage object.
     * Clients are to consider themselves stale until their local UUID matches
     * the server's UUID.
     */
    METHOD_DEFINE(generateSyncUUID),

    /**
     * getResupply(String type) -> HASHMAP
     *
     * Get resupply status for a given type.
     *
     * Result HASHMAP contains:
     *      - vehicles: ARRAY of vehicle UUIDs
     *      - current: INT current resupply amount
     *      - max: INT maximum resupply amount
     *      - vanilla: BOOL whether the resupply is vanilla
     */
    METHOD_DEFINE(getResupply),

    /**
     * getVehicleTOC() -> HASHMAP
     *
     * Get the Table of Contents (TOC) for vehicles in the garage.
     */
    METHOD_DEFINE(getVehicleTOC),

    /**
     * isStale() -> Bool
     *
     * Determine if the garage data is stale.
     */
    METHOD_DEFINE(isStale),

    /**
     * load() -> Nothing
     *
     * Load garage data from storage.
     */
    METHOD_DEFINE(load),

    /**
     * onVehicleDelete(String vehicleUUID) -> Nothing
     *
     * Handle vehicle deletion from storage.
     */
    METHOD_DEFINE(onVehicleDelete),

    /**
     * onVehicleGaraged(Vehicle vehicle, Object player, Object vehicleObject) -> Nothing
     *
     * Handle vehicle being garaged.
     */
    METHOD_DEFINE(onVehicleGaraged),

    /**
     * resupplyVehicles(String type, Array vehicles) -> Array
     *
     * Resupply vehicles with given resupply type in the garage.
     *
     * Returns ARRAY of vehicle UUIDs that were resupplied.
     */
    METHOD_DEFINE(resupplyVehicles),

    /**
     * resupplyVehiclesServer(String type, Array vehicleUUIDs, String responseKey, Number responseRecipient) -> Array
     *
     * Server-side handler to resupply vehicles with given resupply type in the garage.
     *
     * Returns ARRAY of vehicle UUIDs that were resupplied.
     */
    METHOD_DEFINE(resupplyVehiclesServer),

    /**
     * sync() -> Nothing
     *
     * Sync garage singleton object with clients.
     */
    METHOD_DEFINE(sync),

    /**
     * syncAndNotify() -> Nothing
     *
     * Sync garage singleton object with clients. Trigger A3OVG_EVENT_GARAGE_CHANGED_AFTER on clients.
     */
    METHOD_DEFINE(syncAndNotify)
];
