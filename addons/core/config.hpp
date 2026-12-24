// Open vehicle garage config class
class A3OVG_CONFIG_CLASS_BASE {
    scope = 0;

    #define FEATURE_ENABLED(feature) ([configFile >> QQUOTE(A3OVG_Config) >> QQUOTE(Features) >> QQUOTE(feature), QQUOTE(NUMBER), 0] call CBA_fnc_getConfigEntry != 0)
    #define QCOND(condition,string) QUOTE((condition) || {throw LQELSTRING(UI,string)};nil)
    #define __V (_this select 0)
    #define __P (_this select 1)
    class Callbacks {
        // (Bool [Object player]) Whether players can open the garage
        canGarageOpen[] = {
            QUOTE(!(_this select 0 getVariable[ARR_2(QQEGVAR(core,isPlacing),false)]) || {throw false};nil)
        };

        // (Bool [Object attached]) Whether things attached to a vehicle can be ignored when garaging
        canIgnoreAttached = QUOTE(([ARR_3(QQUOTE(Chemlight_base),QQUOTE(IRStrobeBase),QQUOTE(ACE_IR_Strobe_Effect))] findIf {(_this select 0) isKindOf _x} != -1) || {throw false};nil);

        // (Bool [Object vehicle, Object player[, Object parentVehicle]]) Whether players can store a vehicle in the garage
        canVehicleGarage[] = {
            QCOND(FEATURE_ENABLED(allowGaragingNonVehicleObjects) || {[ARR_3(QQUOTE(LandVehicle),QQUOTE(Ship),QQUOTE(Air))] findIf {__V isKindOf _x} != -1},VehicleGarageDeniedNotAVehicle),
            QCOND(alive __V,VehicleGarageDeniedDead),
            QCOND(locked __V <= 1,VehicleGarageDeniedLocked),
            QCOND(FEATURE_ENABLED(allowGaragingCrewedVehicles) || {crew __V isEqualTo []},VehicleGarageDeniedCrewed),
            // Called "normally" (with args vehicle+player), we don't want the vehicle attached to anything
            QCOND((count _this isNotEqualTo 2) || { isNull attachedTo __V },VehicleGarageDeniedAttachedToSomething),
            // Called alternatively (with args vehicle+player+parentVehicle), we _want_ the vehicle attached to parentVehicle
            QCOND((count _this isNotEqualTo 3) || { !isNull attachedTo __V && { attachedTo __V isEqualTo (_this select 2) } },VehicleGarageDeniedAttachedToSomething)
        };

        // (Bool [Hashmap vehicle, Object player]) Whether players can un-garage a vehicle
        canVehicleUngarage[] = {};

        // (Bool [Vehicle vehicle, Object player]) Whether players can lock a vehicle from within the garage
        canVehicleLock[] = {
            QCOND(__V call[ARR_2(QQUOTE(canLock),[__P])],VehicleLockDeniedOwner)
        };

        // (Bool [Vehicle vehicle, Object player]) Whether players can unlock a vehicle from within the garage
        canVehicleUnlock[] = {
            QCOND(__V call[ARR_2(QQUOTE(canUnlock),[__P])],VehicleUnlockDeniedOwner)
        };
    };
    #undef __P
    #undef __V
    #undef QCOND
    #undef FEATURE_ENABLED

    // Feature configurations
    class Features {
        // Allow garaging crewed vehicles
        // This should only be enabled if your garage integration handles crewed vehicles separately
        allowGaragingCrewedVehicles = 0;
        // Allow garaging non-vehicle objects
        // This should only be enabled if your garage integration handles non-vehicle objects separately
        allowGaragingNonVehicleObjects = 0;
        // Time (in seconds) after which a vehicle mutex expires. Mutexes are granted during vehicle selection.
        // Prevents two players from selecting the same vehicle at the same time.
        mutexTTL = 180;
        // Whether each faction has its own separate storage for vehicles
        perFactionStorage = 1;
        // Save vehicle inventory on garage store
        storeInventory = 1;
        // Add "garage vehicle" user actions to any vehicle
        vehicleUserActionGlobal = 1;
        // Radius around a garage in which vehicles can be garaged
        vehicleUserActionRadius = 50;
        // Maximum distance a player can be from their vehicle to garage it
        vehicleUserActionRange = 10;
    };

    // Dummy strings so HEMTT picks them up as "used"; it doesn't within quotes in .hpp files
    class Strings {
        class UI {
            stringsUsed[] = {
                ECSTRING(ui,VehicleGarageDeniedAttachedToSomething),
                ECSTRING(ui,VehicleGarageDeniedCrewed),
                ECSTRING(ui,VehicleGarageDeniedDead),
                ECSTRING(ui,VehicleGarageDeniedLocked),
                ECSTRING(ui,VehicleGarageDeniedNotAVehicle),
                ECSTRING(ui,VehicleGarageDeniedTooFarFromVehicle),
                ECSTRING(ui,VehicleLockDeniedOwner),
                ECSTRING(ui,VehicleUnlockDeniedOwner)
            };
        };
    };
};
