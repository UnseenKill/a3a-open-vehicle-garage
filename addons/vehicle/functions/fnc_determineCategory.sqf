#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_determineCategory

Description:
    Determines the category of a vehicle based on configured filters.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _object - Vehicle hashmap object <HASHMAP>

Optional:

Example:
    (begin example)
    [_vehicle, _self] call a3ovg_vehicle_fnc_determineCategory;
    (end example)

Returns:
    <STRING> Category name

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(determineCategory));

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_object", nil, [createHashMap]]
]) exitWith {};

if !assert(!isNull _vehicle) exitWith {};
if !assert(VALIDATE_OBJECT(_object,QUOTE(DOUBLES(PREFIX,vehicle)))) exitWith {};

private _keys = GVAR(categoryFilters) get "priority";
private _index = _keys findIf {
    private _categoryData = GVAR(categoryFilters) get "filters" get _x;
    private _filters = _categoryData get "filter";

    _filters findIf { [_vehicle, _object] call _x } != -1;
};

// There's a category to which any vehicle can default to; hence the assertion
if !assert(_index != -1) exitWith {};

_keys select _index;
