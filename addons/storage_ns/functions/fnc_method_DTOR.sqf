#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_ns_fnc_method_DTOR

Description:
    Destructor for namespace storage backend.

Parameters:

Optional:

Example:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(DTOR);

if !(_self get "_autoCommit") then {
    private _nsKeyTemp = _self get "_nsKeyTemp";
    LOG_1("cleaning up temporary storage key %1",str _nsKeyTemp);
    _self call["getNamespace", []] setVariable[_nsKeyTemp, nil];
};

nil;
