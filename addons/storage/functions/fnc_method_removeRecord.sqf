#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_storage_fnc_method_removeRecord

Description:
    Remove all storage entries associated with given record UUID.

Parameters:
    0: _section - Storage section <STRING>
    1: _uuid - Record UUID <STRING>

Optional:

Example:
    (begin example)
    _storage call["removeRecord", [A3OVG_SECTION_VEHICLE, "vehicle-uuid-1234"]];
    (end example)

Returns:
    <BOOL> Success status

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(removeRecord);

if !assert(params[
    ["_section", nil, [""]],
    ["_uuid", nil, [""]]
]) exitWith { false };

try {
    private _properties = _self call["read", [_section, _uuid, [[]]]];
    private _separator = _self get "_prefixSeparator";

    MTRACE_2(QUOTE(removeRecord),_uuid,RETDEF(_properties,"N/A"));

    if !(isNil "_properties") then {
        _properties apply {
            _self call["removeKey", [_section, [_uuid, _x] joinString _separator]];
        };
    };

    _self call["removeKey", [_section, _uuid]];
    _self call["commit", []];

    true;
} catch {
    ERROR_MSG_3("%1() failed to remove record for UUID %2: %3",QFUNC(method_removeRecord),_uuid,str _exception);
    false;
};
