#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_visual_fnc_getPositionAsyncOnPlaced

Description:
    Callback function triggered when the asynchronous position retrieval is successfully completed.

Parameters:
    0: _vehicle - Placed vehicle object <OBJECT>
    1: _position - Position of the placed vehicle <ARRAY>
    2: _vectorDirAndUp - Vector direction and up of the placed vehicle <ARRAY>
    3: _params - Additional callback parameters <ARRAY>
        [0] - _pp - Placement provider object <HASHMAP>
        [1] - _callback - Original `getPositionAsync` callback <CODE>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(getPositionAsyncOnPlaced),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_position", nil, [[]]],
    ["_vectorDirAndUp", nil, [[]]],
    ["_params", nil, [[]]]
]) exitWith {};

if !assert(_params params[
    ["_pp", nil, [createHashMap]],
    ["_callback", nil, [{}]]
]) exitWith {};

_pp set["_position", _position];
_pp set["_vdup", _vectorDirAndUp];

[_callback, [_pp]] call CBA_fnc_execNextFrame;

nil;
