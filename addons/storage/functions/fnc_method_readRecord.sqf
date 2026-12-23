#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_fnc_method_readRecord

Description:
    Load serialized record data from storage backend.

Parameters:
    0: _section - Storage section <STRING>
    1: _uuid - Record UUID <STRING>

Optional:

Example:
    (begin example)
    private _data = _storage call["readRecord", [A3OVG_SECTION_VEHICLE, "vehicle-uuid-1234"]];
    (end example)

Returns:
    <HASHMAP> Record data if found, nil otherwise.

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(readRecord);

if !assert(params[
    ["_section", nil, [""]],
    ["_uuid", nil, [""]]
]) exitWith {};

private _dataKeys = _self call["read", [_section, _uuid, [[]]]];
private _data = createHashMap;

_dataKeys apply {
    private _subKey = [_uuid, _x] joinString (_self get "_prefixSeparator");
    _data set[_x, _self call["read", [_section, _subKey]]];
};

_data;
