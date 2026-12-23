#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_ns_fnc_method_writeKey

Description:
    Write value to namespace storage backend.

Parameters:
    0: _section - Section name <STRING>
    1: _key - Key name <STRING>
    2: _value - Value to write <ANY>

Optional:

Example:
    (begin example)
    _storage call["writeKey", ["vehicles", "vehicle_1234", _vehicleData]];
    (end example)

Returns:
    <BOOL> Success status

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(writeKey);

if !assert(params[
    ["_section", nil, [""]],
    ["_key", nil, [""]],
    ["_value", nil]
]) exitWith { false };

private _storageData = _self call["getStorage", []];

if !(_section in _storageData) then {
    _storageData set[_section, createHashMap];
};

_storageData get _section set[_key, _value];

true;
