#include "script_component.hpp"

LOG("Garage singleton init");
A3OVG_GET_CONFIG(_config);

private _garageClassName = getText(_config >> "Garage" >> "className");
LOG_1("Creating singleton from class %1",str _garageClassName);

try {
    [A3OVG_EVENT_GARAGE_INIT_BEFORE, []] call EFUNC(core,triggerLocalEvent);
    GVAR(garage) = [_garageClassName, []] call EFUNC(util,new);
    [A3OVG_EVENT_GARAGE_INIT_AFTER, [GVAR(garage)]] call EFUNC(core,triggerLocalEvent);
} catch {
    ERROR_1("Failed to initialize garage singleton: %1",_exception);
};

[A3OVG_EVENT_VEHICLE_DELETE_AFTER, { GVAR(garage) call["onVehicleDelete", _this] }] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_VEHICLE_GARAGE_AFTER, { GVAR(garage) call["onVehicleGaraged", _this] }] call CBA_fnc_addEventHandler;

nil;
