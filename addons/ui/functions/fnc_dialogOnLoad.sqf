#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnLoad

Description:
    Function called when the Garage Dialog is loaded. Sets up necessary data
    and UI elements.

Parameters:
    0: _display - Dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(dialogOnLoad));

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _display) exitWith {};

A3OVG_UI_PUSH_CONTEXT();
if !(["canGarageOpen", [player]] call EFUNC(core,runCallback)) exitWith {
    while { dialog } do { closeDialog 1 };
    ERROR("Garage Dialog load denied: canGarageOpen returned false.");
    [LELSTRING(UI,OpenGarageDenied)] call EFUNC(ui,showHint);
};

[_display] call FUNC(dialogSetup);

[A3OVG_EVENT_UI_DIALOG_LOAD, [_display]] call EFUNC(core,localEvent);

[] call FUNC(dialogLoadUI);

nil;
