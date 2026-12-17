#define COMPONENT vehicle

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_VEHICLE
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "\z\a3ovg\addons\main\script_mod.hpp"
#include "\z\a3ovg\addons\main\script_macros.hpp"
