#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_updateVehicleTOC

Description:
    Update the Table of Contents (TOC) for vehicles in storage.

Parameters:
    0: _uuid - Vehicle UUID <STRING>
    1: _data - Vehicle data <HASHMAP>
    2: _create - Whether to create or delete entry <BOOL>

Optional:

Example:
    (begin example)
    _garage call["updateVehicleTOC", [_uuid, _data, true]];
    (end example)

Returns:
    <BOOL> Success status

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(updateVehicleTOC);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_uuid", nil, [""]],
    ["_data", nil, [createHashMap]],
    ["_create", nil, [false]]
]) exitWith { false };

private _storage = [] call EFUNC(core,getStorage);
private _result = if !(_create) then {
    _storage call["removeKey", [A3OVG_SECTION_TOC, _uuid]];
} else {
    _storage call["write", [A3OVG_SECTION_TOC, _uuid, _data]];
};

if (_result) then {
    _storage call["commit", []];
};

_result;
