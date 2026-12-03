#include "script_component.hpp"

ADDON = false;
#include "XEH_PREP.hpp"
ADDON = true;

GVAR(classRegistry) = createHashMap;

LOG("class registry is open");
