#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_util_fnc_new

Description:
    Create instance of registered class.

Parameters:
    0: _className - Class name <STRING>

Optional:
    1: _ctorArguments - Constructor arguments <ARRAY> (default: [])

Example:
    (begin example)
    ["A3OVG_myClass", [123, false, "Hello world."]] call a3ovg_util_fnc_new;
    (end example)

Returns:
    <HASHMAP-OBJECT> New instance of class.

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(new),_this);

if !assert(params[
    ["_className", nil, [""]]
]) exitWith {};

private _ctorArguments = param[1, [], [[]]];

if !assert(_className in GVAR(classRegistry)) exitWith {
    throw format["Class %1 is not registered.", str _className];
};

private _classDef = GVAR(classRegistry) get _className;
#ifndef GETTING_A_SUPER_CALL_TO_WORK_IS_IMPOSSIBLE_WITH_THIS_BUGGY_ENGINE
createHashMapObject[_classDef, _ctorArguments];
#else
private _object = createHashMapObject[_classDef, _ctorArguments];

// We've seen instances of object instances having a "#type" property of:
// ["classC","classB","classA","classB","classA"]
// which kind of sends a3ovg_util_fnc_getParentMethod into recursion hell.
// Try to clean the "#type" array from left to right, discarding things we've
// already seen on the way.

private _typeArray = _object get "#type";
private _cleanedTypeArray = [];
_typeArray apply { _cleanedTypeArray pushBackUnique _x };

if (_typeArray isNotEqualTo _cleanedTypeArray) then {
    WARNING_4("%1(): cleaned #type array for object of class %2 (from=%3;to=%4)",QFUNC(new),str _className,_typeArray,_cleanedTypeArray);
};

_object set["#type", _cleanedTypeArray];

_object;
#endif
