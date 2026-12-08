#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogLoadUI

Description:
    Load relevant data into the Garage Dialog UI elements.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogLoadUI),_display);

private _garage = _display getVariable QGVAR(garage);

// Set dialog to "loading" and trigger loading of TOC from server
[true] call FUNC(dialogSetLoading);
[{
    params["_display","_garage"];

    private _toc = _garage call["getVehicleTOC", []];
    _display setVariable[QGVAR(toc), _toc];

    TRACE_1(QFUNC(dialogOnLoad),_toc);

    if (keys _toc isEqualTo []) exitWith {
        [LLSTRING(GarageDialog_Status_NoVehiclesInGarage)] call FUNC(showHintSingle);
        while { dialog } do { closeDialog 1 };
    };

    [] call FUNC(dialogOnUpdateTOC);
    [false] call FUNC(dialogSetLoading);

    [{ ctrlSetFocus _this }, _display getVariable QGVAR(controls) get "treeView", 10] call CBA_fnc_execAfterNFrames;

}, [_display, _garage]] spawn FUNC(dialogAwaitSync);

nil;
