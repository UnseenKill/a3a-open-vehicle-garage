#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_classDefinition

Description:
    Return vehicle OO class definition.

Parameters:

Optional:

Example:

Returns:
    <HASHMAP> - Vehicle class definition

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
createHashMapFromArray[
    ["#type", QADDON],
    ["#flags", ["sealed", "unscheduled"]],

    // Properties

    // <BOOL> - can vehicle show license plates
    ["_canShowPlates", nil],
    // <STRING> - key of vehicle category, lowercase classname
    ["_category", nil],
    // <STRING> - vehicle classname
    ["_className", nil],
    // <STRING> - vehicle display name
    ["_displayName", nil],
    // <STRING> - faction of the vehicle
    ["_faction", nil],
    // <BOOL> - is vehicle armed
    ["_isArmed", nil],
    // <STRING> - vehicle owner's playerUID
    ["_owner", nil],
    // <STRING> - vehicle locked to owner only (UID)
    ["_ownerLock", nil],
    // <HASHMAP> - serialized vehicle data; populated on load
    ["_serialized", nil],
    // <STRING> - vehicle unique identifier
    ["_uuid", nil],
    // <OBJECT> - vehicle object
    ["_vehicle", nil],

    // Methods
    //
    // Methods that persist (write, saveProperties, delete) run on the server only.
    // Clients call the free functions EFUNC(vehicle,write), EFUNC(vehicle,saveProperties)
    // and EFUNC(vehicle,delete), which route the request to the server.

    /**
     * CTOR(Object vehicle[, String uuid]) -> Nothing
     *
     * Constructor method for vehicle object.
     */
    METHOD_DEFINE_NAME(#create,CTOR),

    /**
     * toString() -> String
     *
     * Convert vehicle object to string representation.
     */
    METHOD_DEFINE_NAME(#str,toString),

    /**
     * canLock(Object player) -> Boolean
     *
     * Check if the vehicle can be locked by a player.
     */
    METHOD_DEFINE(canLock),

    /**
     * canUnlock(Object player) -> Boolean
     *
     * Check if the vehicle can be unlocked by a player.
     */
    METHOD_DEFINE(canUnlock),

    /**
     * createUUID() -> String
     *
     * Generate a new UUID for the vehicle.
     */
    METHOD_DEFINE(createUUID),

    /**
     * delete() -> Nothing
     *
     * Delete the vehicle from storage.
     */
    METHOD_DEFINE(delete),

    /**
     * getCanShowPlates() -> Boolean
     *
     * Check if the vehicle can show license plates.
     */
    METHOD_DEFINE_GETTER(getCanShowPlates,_canShowPlates),

    /**
     * getCategory() -> Hashmap
     *
     * Get vehicle category metadata.
     */
    METHOD_DEFINE(getCategory),

    /**
     * getClassName() -> String
     *
     * Get the class name of the vehicle.
     */
    METHOD_DEFINE_GETTER(getClassName,_className),

    /**
     * getDisplayName() -> String
     *
     * Get the display name of the vehicle.
     */
    METHOD_DEFINE_GETTER(getDisplayName,_displayName),

    /**
     * getFaction() -> Side
     *
     * Get the faction of the vehicle.
     */
    METHOD_DEFINE(getFaction),

    /**
     * getResupplyGauge(String supplyType) -> Array[current, max, isVanilla]
     *
     * Get resupply gauge information for a specific supply type.
     */
    METHOD_DEFINE(getResupplyGauge),

    /**
     * getSerialized() -> HashMap
     *
     * Get a deep copy of the serialized vehicle data. Changes to the copy do not persist.
     */
    METHOD_DEFINE(getSerialized),

    /**
     * getStateGauge(String supplyType) -> Number
     *
     * Get vehicle state gauge information (ammo/fuel/damage) [0-1].
     */
    METHOD_DEFINE(getStateGauge),

    /**
     * getUUID() -> String
     *
     * Get the UUID of the vehicle.
     */
    METHOD_DEFINE_GETTER(getUUID,_uuid),

    /**
     * hasResupplyCapability(String resupplyType) -> Boolean
     *
     * Check if the vehicle has resupply capability.
     */
    METHOD_DEFINE(hasResupplyCapability),

    /**
     * isLocked() -> Boolean
     *
     * Check if the vehicle is locked to its owner.
     */
    METHOD_DEFINE(isLocked),

    /**
     * loadFrom(HashMap data) -> Nothing
     *
     * Load vehicle data from serialized data.
     */
    METHOD_DEFINE(loadFrom),

    /**
     * restore(Object vehicle) -> Nothing
     *
     * Restore fuel, damage, inventory, customization etc.
     */
    METHOD_DEFINE(restore),

    /**
     * restoreCustomization(Object vehicle, Array data) -> Nothing
     *
     * Restore vehicle customization from serialized data.
     */
    METHOD_DEFINE(restoreCustomization),

    /**
     * restoreDamage(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle damage from serialized data.
     */
    METHOD_DEFINE(restoreDamage),

    /**
     * restoreFuel(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle fuel from serialized data.
     */
    METHOD_DEFINE(restoreFuel),

    /**
     * restoreInventory(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle inventory from serialized data.
     */
    METHOD_DEFINE(restoreInventory),

    /**
     * restoreMisc(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle miscellaneous data from serialized data.
     */
    METHOD_DEFINE(restoreMisc),

    /**
     * restoreResupply(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle resupply from serialized data.
     */
    METHOD_DEFINE(restoreResupply),

    /**
     * restoreWeaponry(Object vehicle, HashMap data) -> Nothing
     *
     * Restore vehicle weaponry from serialized data.
     */
    METHOD_DEFINE(restoreWeaponry),

    /**
     * resupply(String type[, Number fuel]) -> Nothing
     *
     * Resupply the serialized vehicle data of the given type. Fuel is set to the given level, 0 to 1.
     */
    METHOD_DEFINE(resupply),

    /**
     * drawResupply(String type, Boolean vanilla, Number amount) -> Number
     *
     * Draw up to the given amount from the resupply stock of this vehicle. Returns the amount drawn.
     */
    METHOD_DEFINE(drawResupply),

    /**
     * saveProperties() -> Nothing
     *
     * Save vehicle properties to persistent storage.
     */
    METHOD_DEFINE(saveProperties),

    /**
     * serialize() -> HashMap
     *
     * Convert vehicle to serializable data.
     */
    METHOD_DEFINE(serialize),

    /**
     * serializeDamage(HashMap data) -> Nothing
     *
     * Serialize vehicle damage state into data.
     */
    METHOD_DEFINE(serializeDamage),

    /**
     * serializeFuel(HashMap data) -> Nothing
     *
     * Serialize vehicle fuel state into data.
     */
    METHOD_DEFINE(serializeFuel),

    /**
     * serializeInventory(HashMap data) -> Nothing
     *
     * Serialize vehicle inventory into data.
     */
    METHOD_DEFINE(serializeInventory),

    /**
     * serializeMisc(HashMap data) -> Nothing
     *
     * Serialize vehicle miscellaneous data into data.
     */
    METHOD_DEFINE(serializeMisc),

    /**
     * serializeProperties(HashMap data) -> Nothing
     *
     * Serialize vehicle properties into data.
     */
    METHOD_DEFINE(serializeProperties),

    /**
     * serializeResupply(HashMap data) -> Nothing
     *
     * Serialize vehicle resupply state into data.
     */
    METHOD_DEFINE(serializeResupply),

    /**
     * serializeTOC() -> HashMap
     *
     * Serialize vehicle Table of Contents data.
     */
    METHOD_DEFINE(serializeTOC),

    /**
     * serializeWeaponry(HashMap data) -> Nothing
     *
     * Serialize vehicle weaponry state into data.
     */
    METHOD_DEFINE(serializeWeaponry),

    /**
     * setDisplayName(String displayName) -> Nothing
     *
     * Set the display name of the vehicle.
     */
    METHOD_DEFINE_SETTER(setDisplayName,_displayName),

    /**
     * setCustomization(Array customization) -> Nothing
     *
     * Set the customization of the serialized vehicle data. Persisting is up to the caller.
     */
    METHOD_DEFINE(setCustomization),

    /**
     * setFaction(Side faction) -> Nothing
     *
     * Set the faction of the vehicle.
     */
    METHOD_DEFINE(setFaction),

    /**
     * setLocked(Boolean locked) -> Nothing
     * setLocked(String uid) -> Nothing
     *
     * Clear vehicle lock (locked=false) or set to specific playerUID.
     */
    METHOD_DEFINE(setLocked),

    /**
     * setOwner(Number playerUID) -> Nothing
     *
     * Set the vehicle owner.
     */
    METHOD_DEFINE(setOwner),

    /**
     * setVehicle(Object vehicle) -> Nothing
     *
     * Set the vehicle object.
     */
    METHOD_DEFINE(setVehicle),

    /**
     * write() -> HashMap
     *
     * Write vehicle data to a storage backend.
     */
    METHOD_DEFINE(write)
];
