#include "script_component.hpp"

[A3OVG_EVENT_GARAGE_INIT_AFTER, {
    if !assert(params[
        ["_garage", nil, [createHashMap]]
    ]) exitWith {};
    if !assert(VALIDATE_OBJECT(_garage,QADDON)) exitWith {};

    _garage call["sync", []];
}] call CBA_fnc_addEventHandler;

nil;
