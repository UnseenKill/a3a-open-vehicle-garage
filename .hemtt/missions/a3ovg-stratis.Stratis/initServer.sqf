//#define OVERRIDE_UUID_GENERATION
#define DEBUG_MODE_FULL
#include "script_component.hpp"

["PREFIX"] call A3OVG_fnc_setStoragePrefix;

#ifdef OVERRIDE_UUID_GENERATION
missionNamespace setVariable[QEFUNC(vehicle,getUUID), {
    TRACE_1(QEFUNC(vehicle,getUUID_Override),_this);
    "deadbeef-baad-f000-000d-aaaaaaaaaaaa";
}];
#endif // OVERRIDE_UUID_GENERATION

[] spawn A3OVG_fnc_loadGarage;
