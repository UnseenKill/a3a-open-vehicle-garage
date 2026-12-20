#include "script_component.hpp"

INFO_1("Running A3OVG version %1",QUOTE(VERSION_STR));

if !([] call FUNC(verifyConfig)) then {
    ERROR("Configuration verification failed. Check RPT above this message for details.");
} else {
    LOG("Configuration verified successfully.");
    GVAR(callbacks) = compileFinal([] call FUNC(compileCallbacks));

    if (isServer) then {
        // Variable is initialized in preInit, but we publish in postInit
        publicVariable QGVAR(garageObjects);
    };
};

#ifndef __A3OVG_PRODUCTION__
[A3OVG_EVENT_VEHICLE_PLACED_AFTER, {
    params["", "_object", "_player"];
    LOG_2("Vehicle placed event triggered; vehicle=%1, player=%2",typeOf _object,name _player);

    allCurators apply {
        _x addCuratorEditableObjects[[_object], false];
    };
}] call CBA_fnc_addEventHandler;
#endif // __A3OVG_PRODUCTION__
