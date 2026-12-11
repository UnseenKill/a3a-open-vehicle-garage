#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnLoad

Description:
    Function called when the Garage Dialog is loaded. Sets up necessary data
    and UI elements.

Parameters:
    0: _dialog - Dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(dialogOnLoad));
A3OVG_GET_CONFIG(_config);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

A3OVG_UI_PUSH_CONTEXT();
if !(["canGarageOpen", [player]] call EFUNC(core,runCallback)) exitWith {
    while { dialog } do { closeDialog 1 };
    ERROR("Garage Dialog load denied: canGarageOpen returned false.");
    [LELSTRING(UI,OpenGarageDenied)] call EFUNC(ui,showHint);
};

// If per-faction garage is enabled, set vehicle filter routine
_dialog setVariable[QGVAR(vehicleTocFilter), { true }];

if (A3OVG_FEATURE_ENABLED(_config,perFactionStorage)) then {
    player setVariable[QGVAR(playerSide), switch(side player) do {
        case west: { "west" }; 
        case east: { "east" }; 
        case independent: { "independent" }; 
        case civilian: { "civilian" }; 
        default { "unknown" };
    }];
    _dialog setVariable[QGVAR(vehicleTocFilter), {
        (_this get "faction") isEqualTo (player getVariable QGVAR(playerSide));
    }];
};

// Run event handlers setup, UI initialization
[_dialog] call FUNC(dialogSetup);

[A3OVG_EVENT_UI_DIALOG_LOAD, [_dialog]] call EFUNC(core,triggerLocalEvent);

[] call FUNC(dialogLoadUI);

nil;
