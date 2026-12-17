#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_ooGetParentMethod

Description:
    Retrieve parent method for hashmap object instance from class registry.

Parameters:
    0: _self - Instance <HASHMAP-OBJECT>
    1: _methodName - Method name <STRING>

Optional:

Example:
    (begin example)
    [_self, "thisMethod"] call a3ovg_fnc_ooGetParentMethod;
    (end example)

Returns:
    <CODE>

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(ooGetParentMethod),_this);

call EFUNC(util,getParentMethod);
