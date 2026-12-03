#include "script_component.hpp"

[A3OVG_EVENT_GARAGE_COMMIT_CHANGES, {
    private _garage = [] call FUNCMAIN(getGarage);
    _garage call["save", []];
}] call CBA_fnc_addEventHandler;

nil;
