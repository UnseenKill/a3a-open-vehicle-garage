#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_classDefinition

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
    ["#flags", ["sealed", "unscheduled"]],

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
     * apply(Code callback) -> Array
     *
     * Iterate over vehicles like `apply` does.
     *
     * Return value is array of applied values from callback.
     */
    METHOD_DEFINE(apply),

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
     * canResupplyAmmo([Vehicle vehicle]) -> Bool
     *
     * Determine if a garaged vehicle can resupply ammunition.
     */
    METHOD_DEFINE_BODY(canResupplyAmmo,{ _self call[ARR_2("canResupply",[ARR_2(A3OVG_RESUPPLY_AMMO,param[ARR_3(0,nil,[objNull])])])] }),

    /**
     * canResupplyFuel([Vehicle vehicle]) -> Bool
     *
     * Determine if a garaged vehicle can resupply fuel.
     */
    METHOD_DEFINE_BODY(canResupplyFuel,{ _self call[ARR_2("canResupply",[ARR_2(A3OVG_RESUPPLY_FUEL,param[ARR_3(0,nil,[objNull])])])] }),

    /**
     * canResupplyRepair([Vehicle vehicle]) -> Bool
     *
     * Determine if a garaged vehicle can repair vehicles.
     */
    METHOD_DEFINE_BODY(canResupplyRepair,{ _self call[ARR_2("canResupply",[ARR_2(A3OVG_RESUPPLY_REPAIR,param[ARR_3(0,nil,[objNull])])])] }),

    /**
     * count(Code callback) -> Number
     *
     * Iterate over vehicles like `count` does.
     *
     * Return value is number of items matching the callback.
     */
    METHOD_DEFINE(count),

    /**
     * doResupply(Hashmap stock, String type, Hashmap updates, Vehicle vehicle) -> Bool
     *
     * Perform resupply on the given vehicle.
     */
    METHOD_DEFINE(doResupply),

    /**
     * find(Code callback) -> Array
     *
     * Iterate over vehicles like `select` does.
     *
     * Return value is array of matched values from callback.
     */
    METHOD_DEFINE(find),

    /**
     * findFirst(Code callback) -> Value
     *
     * Iterate over vehicles like `findIf` does.
     *
     * Return value is first matched value from callback or `nil` if none found.
     */
    METHOD_DEFINE(findFirst),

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
     * purge([String prefix]) -> Nothing
     *
     * Purge vehicle data and TOC entries from storage.
     */
    METHOD_DEFINE(purge),

    /**
     * readVehicleTOC() -> HASHMAP
     *
     * Read the Table of Contents (TOC) for vehicles from storage.
     */
    METHOD_DEFINE(readVehicleTOC),

    /**
     * resupplyVehicles(String type, Array vehicles) -> Array
     *
     * Resupply vehicles with given resupply type in the garage.
     *
     * Returns ARRAY of vehicle UUIDs that were resupplied.
     */
    METHOD_DEFINE(resupplyVehicles),

    /**
     * save() -> Nothing
     *
     * Save garage data to storage.
     */
    METHOD_DEFINE(save),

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
    METHOD_DEFINE(syncAndNotify),

    /**
     * updateVehicleTOC(String uuid, HashMap data, Bool create) -> Bool
     *
     * Update the Table of Contents (TOC) for vehicles in storage.
     */
    METHOD_DEFINE(updateVehicleTOC)
];
