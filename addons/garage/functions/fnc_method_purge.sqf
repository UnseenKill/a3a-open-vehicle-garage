#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_purge

Description:
    Purges vehicle data and TOC entries from storage based on defined criteria.

Parameters:

Optional:
    0: _prefix - Optional prefix <STRING>

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(purge);
A3OVG_VERIFY_SERVER();

private _prefix = param[0, nil, [""]];
private _storage = [] call EFUNC(core,getStorage);
private _keys = _storage call["getSectionKeys", [A3OVG_SECTION_TOC, RETDEF(_prefix,_storage call[ARR_2("getStoragePrefix",[])])]];

_keys apply {
    TRACE_1(QFUNC(method_purge),_x);

    _storage call["removeKey", [A3OVG_SECTION_TOC, _x]];
    _storage call["removeRecord", [A3OVG_SECTION_VEHICLE, _x]];
};

_storage call["commit", []];

nil;
