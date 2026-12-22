#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_fnc_method_writeRecord

Description:
    Save serialized record data to storage backend.

Parameters:
    0: _section - Storage section <STRING>
    1: _uuid - Record UUID <STRING>
    2: _data - Record data to write <HASHMAP>

Optional:

Example:

Returns:
    <BOOL> Success status

Environment:
    Both, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(writeRecord);

if !assert(params[
    ["_section", nil, [""]],
    ["_uuid", nil, [""]],
    ["_data", nil, [createHashMap]]
]) exitWith { false };

try {
    if !(_self call["removeRecord", [_section, _uuid]]) then {
        throw format["failed to delete record UUID %1", _uuid];
    };

    private _keys = keys _data;
    private _separator = _self get "_prefixSeparator";

    _keys sort true;

    if !(_self call["write", [_section, _uuid, _keys]]) exitWith { false };

    _keys apply {
        TRACE_2(QFUNC(method_writeRecord),_x,_data get _x);
        _self call["write", [_section, [_uuid, _x] joinString _separator, _data get _x]];
    };

    _self call["commit", []];

    true;
} catch {
    ERROR_MSG_3("%1() failed to write record for UUID %2: %3",QFUNC(method_writeRecord),_uuid,str _exception);
    false;
};
