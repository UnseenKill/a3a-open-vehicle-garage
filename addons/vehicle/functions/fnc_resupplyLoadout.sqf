#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_resupplyLoadout

Description:
    Refill magazine and pylon entries to their full counts, in place.

Parameters:
    0: _magazines - Magazine entries of a vehicle <ARRAY>
    1: _pylons - Pylon entries of a vehicle <ARRAY>

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(resupplyLoadout),_this);

if !assert(params[
    ["_magazines", nil, [[]]],
    ["_pylons", nil, [[]]]
]) exitWith {};

for "_index" from 0 to (count _magazines - 1) do {
    private _className = (_magazines select _index) select 0;
    (_magazines select _index) set[2, getNumber(configFile >> "CfgMagazines" >> _className >> "count")];
};

for "_index" from 0 to (count _pylons - 1) do {
    private _className = (_pylons select _index) select 3;
    (_pylons select _index) set[4, getNumber(configFile >> "CfgMagazines" >> _className >> "count")];
};

nil;
