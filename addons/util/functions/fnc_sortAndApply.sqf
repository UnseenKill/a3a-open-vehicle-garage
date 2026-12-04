#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_util_fnc_sortAndApply

Description:
    Sort input array and apply a callback

Parameters:
    0: _array - Input array <ARRAY>
    1: _pick - Which index (<NUMBER>) of array elements to sort by or a
        function (<CODE>) whose return value is used as the sort key
    2: _callback - Callback function <CODE>

Optional:
    2: _sortAscending - Whether to sort in ascending order (default: true) <BOOL>

Example:
    (begin example)
    [array, 1, callback, true] call a3ovg_util_fnc_sortAndApply;
    (end example)

Returns:
    Sorted array (copy) <ARRAY>

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(sortAndApply),_this);

if !assert(params[
    ["_array", nil, [[]]],
    ["_pick", nil, [{}, 0]],
    ["_callback", nil, [{}]]
]) exitWith {};

private _picker = if (_pick isEqualType 0) then {
    { [_x select _pick, _x] }
} else {
    { [[_x] call _pick, _x] }
};

private _sortAscending = param[3, true, [true]];
private _sorted = _array apply _picker;

_sorted sort _sortAscending;
_sorted apply { _x select -1 } apply _callback;
