#include "script_component.hpp"

LOG("sealing class registry");

GVAR(classRegistry) = compileFinal GVAR(classRegistry);

nil;
