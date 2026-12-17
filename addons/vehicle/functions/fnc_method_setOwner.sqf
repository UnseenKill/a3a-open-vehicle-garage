#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_setOwner

Description:
    Set the owner of the vehicle.

Parameters:
    0: _player - Player object <OBJECT>
    0: _playerUID - Player UID/object <STRING,OBJECT>

Optional:

Example:
    (begin example)
    _vehicle call["setOwner", [_player]];
    (end example)

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(setOwner);

if !assert(params[
    ["_player", nil, [objNull, ""]]
]) exitWith {};

private _uid = switch true do {
    case (_player isEqualType ""): { _player };
    case (isNull _player): { nil };
    default { getPlayerUID _player };
};

_self set["_owner", RETNIL(_uid)];

nil;
