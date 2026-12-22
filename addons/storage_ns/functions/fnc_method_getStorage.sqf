#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_ns_fnc_method_getStorage

Description:
    Get namespace storage backend hashmap.

Parameters:

Optional:

Example:
    (begin example)
    _storage call["getStorage", []];
    (end example)

Returns:
    <HASHMAP> Namespace storage backend

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getStorage);

private _key = ["_nsKeyTemp","_nsKey"] select(_self get "_autoCommit");
_key = _self get _key;

private _namespace = _self call["getNamespace", []];

// We're keeping this check even though this storage adapter's DTOR should not
// be called anymore when creating the singleton instance.
// DTOR fix: 572ef6692f6340792d8d6b5daaa4f57f3564095f
if !assert(!isNil { _namespace getVariable _key }) then { throw "Something is veeerry messed up." };

_namespace getVariable _key;
