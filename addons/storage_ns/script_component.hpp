#define COMPONENT storage_ns

#define DEBUG_MODE_NORMAL
// #define DEBUG_MODE_FULL
// #define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_STORAGE_NS
    #undef DEBUG_MODE_NORMAL
    #define DEBUG_MODE_FULL
#endif

#include "\z\a3ovg\addons\storage\script_debug_mode_storage.hpp"
#include "\z\a3ovg\addons\main\script_mod.hpp"
#include "\z\a3ovg\addons\main\script_macros.hpp"
