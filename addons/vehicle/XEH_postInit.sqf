#include "script_component.hpp"

INFO("Compiling vehicle categories filters...");

private _compiledFilters = [] call FUNC(compileCategoryFilters);

if (!isNil "_compiledFilters" && { _compiledFilters isEqualType createHashMap }) then {
    GVAR(categoryFilters) = compileFinal _compiledFilters;
};

nil;
