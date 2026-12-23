#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_readVehicleTOC

Description:
    Read the Table of Contents (TOC) for vehicles from storage.

Parameters:

Optional:

Example:
    (begin example)
    private _toc = _garage call["readVehicleTOC", []];
    (end example)

Returns:
    <HASHMAP> - A hashmap representing the vehicle TOC (UUID_raw -> <HASHMAP>).

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(readVehicleTOC);
A3OVG_VERIFY_SERVER();

private _storage = [] call EFUNC(core,getStorage);
private _keys = _storage call["getSectionKeys", [A3OVG_SECTION_TOC, _storage call["getStoragePrefix", []]]];

createHashMapFromArray(_keys apply {
    [_x, _storage call["read", [A3OVG_SECTION_TOC, _x]]];
});
