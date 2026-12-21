#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_util_fnc_callParentMethod

Description:
    Retrieve parent method for hashmap object instance from class registry.

Parameters:
    0: _self - Instance <HASHMAP-OBJECT>
    1: _methodName - Method name <STRING>
    2: _args - Arguments to pass to the parent method <ANY>

Optional:

Example:
    (begin example)
    [_self, "thisMethod", [1, 2, 3]] call a3ovg_util_fnc_callParentMethod;
    (end example)

Returns:
    <ANY> whatever the method returns

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
#ifdef WANT_ARMA_TO_CRASH
TRACE_1(QFUNC(callParentMethod),_this);
#endif /* WANT_ARMA_TO_CRASH */

if !assert(params[
    ["_self", nil],
    ["_methodName", nil, [""]],
    ["_args", nil]
]) exitWith {};

A3OVG_DUMP_TRACE(QFUNC(callParentMethod));

private _types = +(_self get "#type");
private _origTypes = +_types;

TRACE_1(QFUNC(callParentMethod),_types);

// Find first in class registry that actually _has_ the method. We could have
// object C here that, itself, has no method "callMe", but its first parent B
// has. This is what we'll reduce "#type" to first.
//
// Visualization:
//
// Types array of `_self`:
//  [H, G, F, E, D, C, B, A]
//         *     *  *     *   <-- those have `_methodName`
//
// 1.) reduce types to first class with `_methodName`:
//  [F, E, D, C, B, A]
//   *     *  *     *
//
// 2.) delete index zero into `_thisClass`
// 3.) Find next class that has `_methodName`:
//  [E, D, C, B, A]
//      *  *     *
// 4.) Use resulting array, set it as `"#type"` property of `_self`, so this
//      here function will encounter this array as input for step one
//  [D, C, B, A]

/* [1.] */
while { (_types isNotEqualTo []) && {!(_methodName in (GVAR(classRegistry) getOrDefault[_types select 0, createHashMap]))} } do {
    _types deleteAt 0;
};

/* [2.] */
private _thisClass = _types deleteAt 0;

LOG_2("%1(): assume this object is actually %2",QFUNC(callParentMethod),str _thisClass);

/* [3.] */
while { (_types isNotEqualTo []) && {!(_methodName in (GVAR(classRegistry) getOrDefault[_types select 0, createHashMap]))} } do {
    _types deleteAt 0;
};

if (_types isEqualTo [])
    throw format["Class %1 has no parent class with method %2.", _thisClass, str _methodName];

_types params[["_parent", nil, [""]]];

if !assert(_parent in GVAR(classRegistry))
    throw format["Parent class %1 of %2 is not registered in class registry. Cannot call super %3 on this instance.", _parent, _thisClass, str _methodName];

private _definition = GVAR(classRegistry) get _parent;

if !(_methodName in _definition)
    throw format["Parent method %1 (of %2) is not defined in class definition. Cannot call super %3 on this instance.", str _methodName, _thisClass, str _methodName];

private _method = _definition get _methodName;

if ((isNil "_method") || { !(_method isEqualType {}) })
    throw format["Parent method %1 (of %2) is not defined or not a code block", str _methodName, _thisClass];

/* [4.] */
TRACE_2(QFUNC(callParentMethod),_parent,_types);

diag_log text str _method;

_self set["#type", _types];
private _result = [_self, RETNIL(_args)] call _method;
_self set["#type", _origTypes];

TRACE_1(QFUNC(callParentMethod),_self get "#type");

RETNIL(_result);
