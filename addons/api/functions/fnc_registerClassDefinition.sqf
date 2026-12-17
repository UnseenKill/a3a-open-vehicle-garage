#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_registerClassDefinition

Description:
    Register a class definition in the class definition registry.

    Registry is used to look up class definitions by name when calling super
    methods.

Parameters:
    0: _definition - Class definition <HASHMAP>

Optional:

Example:
    (begin example)
    [createHashMapFromArray[
        ["#type", ["A3OVG_class_foobar"]],
        // Additional class definition entries...
    ]] call a3ovg_fnc_registerClassDefinition;
    (end example)

Returns:
    <HASHMAP> The definition as passed and registered.

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(registerClassDefinition),_this);

call EFUNC(util,registerClassDefinition);
