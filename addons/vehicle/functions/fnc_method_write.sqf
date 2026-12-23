#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_write

Description:
    Commit serialized vehicle data to storage backend.

Parameters:

Optional:
    0: _reserialize - Whether to reserialize the vehicle data before writing <BOOL> (default: true)

Example:
    (begin example)
    _vehicle call["write", []];
    (end example)

Returns:
    <BOOL> - Success status

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(write);
A3OVG_VERIFY_SERVER();

private _reserialize = param[0, true, [true]];

private _storage = [] call EFUNC(core,getStorage);
private _data = if (_reserialize) then {
    _self call["serialize", []];
} else {
    _self get "_serialized";
};

private _toc = _self call["serializeTOC", []];

(EGVAR(garage,garage) call["updateVehicleTOC", [_self get "_uuid", _toc, true]]) &&
{ _storage call["writeRecord", [A3OVG_SECTION_VEHICLE, _self get "_uuid", _data]] };
