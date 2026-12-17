#define COMPONENT storage

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_STORAGE
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

// TODO: per-addon debug macros; this isn't transparent...
#include "script_debug_mode_storage.hpp"
#include "\z\a3ovg\addons\main\script_mod.hpp"
#include "\z\a3ovg\addons\main\script_macros.hpp"
#include "script_macros.hpp"
