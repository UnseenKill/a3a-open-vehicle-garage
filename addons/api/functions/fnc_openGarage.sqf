#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_openGarage

Description:
    Open garage

Parameters:

Optional:

Example:
    (begin example)
    [] call a3ovg_fnc_openGarage;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(openGarage));

if !assert(hasInterface) exitWith {};

A3OVG_UI_PUSH_CONTEXT();
if !(["canGarageOpen", [player]] call EFUNC(core,runCallback)) then {
    [LELSTRING(UI,OpenGarageDenied)] call EFUNC(ui,showHint);
} else {
    A3OVG_UI_POP_CONTEXT();
    [A3OVG_EVENT_GARAGE_OPEN_BEFORE, [player]] call EFUNC(core,triggerLocalEvent);
    createDialog QEGVAR(ui,dialog);
    [A3OVG_EVENT_GARAGE_OPEN_AFTER, [player]] call EFUNC(core,triggerLocalEvent);
};

true;
