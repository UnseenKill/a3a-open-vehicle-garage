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
        [0] - _positionProvider - Placement provider object <HASHMAP>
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
    ["_positionProvider", nil, [createHashMap]],
    ["_callback", nil, [{}]]
]) exitWith {};

_positionProvider set["_position", _position];
_positionProvider set["_vdup", _vectorDirAndUp];

[_callback, [_positionProvider]] call CBA_fnc_execNextFrame;

nil;
