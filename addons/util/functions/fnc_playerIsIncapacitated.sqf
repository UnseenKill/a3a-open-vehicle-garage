#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_util_fnc_playerIsIncapacitated

Description:
    Determines whether a player is incapacitated

Parameters:
    0: _player - Player object <OBJECT>

Optional:

Example:
    (begin example)
    [player] call A3OVG_util_fnc_playerIsIncapacitated;
    (end example)

Returns:
    <BOOL> True if the player is incapacitated, false otherwise

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
if !assert(params[
    ["_player", nil, [objNull]]
]) exitWith { false };
if !assert(!isNull _player) exitWith { false };

(!alive _player) || { "INCAPACITATED" isEqualTo lifeState _player };
