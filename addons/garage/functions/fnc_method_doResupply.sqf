#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_doResupply

Description:
    Perform resupply on the given vehicle.

Parameters:
    0: _stock - resupply stock hashmap <HASHMAP>
    1: _type - resupply type <STRING>
    2: _updates - hashmap w/ UUIDs of changed vehicles <HASHMAP>
    3: _vehicle - vehicle to resupply <VEHICLE,OBJECT>

Optional:

Returns:
    <BOOL> - Whether the resupply was successful

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(doResupply);
A3OVG_VERIFY_SERVER();

if !assert(params[
    ["_stock", nil, [createHashMap]],
    ["_type", nil, [""]],
    ["_updates", nil, [createHashMap]],
    ["_vehicle", nil, [createHashMap, objNull]]
]) exitWith {false};

TRACE_2(QFUNC(method_doResupply),_stock,_type);
A3OVG_GET_CONFIG(_config);

private _consumption = if (_stock get "vanilla") then {
    [_config >> "Garage" >> "Resupply" >> "VanillaConsumption" >> _type, "NUMBER", -1] call CBA_fnc_getConfigEntry;
} else {
    -1;
};

if (_consumption < 0) exitWith {
    WARNING_2("Cannot resupply vehicle %1: unknown consumption for type %2",_vehicle,_type);
    false;
};

if (_vehicle isEqualType objNull) then {
    [_vehicle, _type] call EFUNC(vehicle,resupplyObject);
} else {
    _vehicle call["resupply", [_type]];
    _updates set[_vehicle call["getUUID", []], _vehicle];
};

true;
