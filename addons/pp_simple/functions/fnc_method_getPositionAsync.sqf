#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_simple_fnc_method_getPositionAsync

Description:
    Simple position provider implementation of getPositionAsync.

Parameters:
    0: _callback - Callback code receiving calculated position <CODE>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getPositionAsync);

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {};

private _vehicle = _self get "_vehicle";
private _vector = player weaponDirection currentWeapon player;
private _beg = ASLToAGL eyePos player;
private _inFront = _beg vectorAdd (_vector vectorMultiply 15);
private _position = _inFront findEmptyPosition[10, 5, _vehicle call["getClassName", []]];

if !assert(_position isNotEqualTo []) then { throw "Could not find empty position in front of player." };

_self set["_position", _position];
_self set["_vdup", [vectorDir player vectorMultiply -1, surfaceNormal _position]];

[_callback, [_self]] call CBA_fnc_execNextFrame;

nil;
