#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_fnc_method_getKey

Description:
    Retrieve storage key for given UUID.

Parameters:
    0: _uuid - Vehicle UUID <STRING>

Optional:

Example:
    (begin example)
    private _key = _self call["getKey", ["vehicle-uuid-1234"]];
    // _key now contains the storage key associated with the given UUID
    (end example)

Returns:
    <STRING> Storage key

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getKey);

if !assert(params[
    ["_uuid", nil, [""]]
]) exitWith { "" };

private _prefix = _self call["getStoragePrefix", []];

if (isNil "_prefix") exitWith { _uuid };

[_prefix, _uuid] joinString (_self get "_prefixSeparator");
