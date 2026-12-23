#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_drawResupply

Description:
    Draw up to the given amount from the resupply stock of this vehicle.

Parameters:
    0: _type - Resupply type <STRING>
    1: _vanilla - Whether the stock is measured in vanilla cargo units <BOOL>
    2: _amount - Amount to draw <NUMBER>

Optional:

Returns:
    <NUMBER> - Amount actually drawn

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(drawResupply);

if !assert(params[
    ["_type", nil, [""]],
    ["_vanilla", nil, [true]],
    ["_amount", nil, [0]]
]) exitWith {0};

private _stockData = _self get "_serialized" get "resupply" get _type;
private _key = ["aceCurrent", "cargo"] select _vanilla;
private _available = _stockData get _key;
private _taken = (_amount min _available) max 0;

if (_taken > 0) then {
    _stockData set[_key, _available - _taken];
};

_taken;
