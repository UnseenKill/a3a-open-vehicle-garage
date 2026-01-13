#include "script_component.hpp"

INFO("Compiling vehicle categories filters...");
GVAR(categoryFilters) = compileFinal([] call FUNC(compileCategoryFilters));
