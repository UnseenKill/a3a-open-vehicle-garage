#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogLoadUI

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
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogLoadUI),_dialog);

private _garage = _dialog getVariable QGVAR(garage);

// Set dialog to "loading" and trigger loading of TOC from server
[true] call FUNC(dialogSetLoading);
[{
    params["_dialog","_garage"];

    private _toc = _garage call["getVehicleTOC", []];
    _toc = [_toc] call FUNC(filterTOC);
    _dialog setVariable[QGVAR(toc), _toc];

    TRACE_1(QFUNC(dialogOnLoad),_toc);

    if (keys _toc isEqualTo []) exitWith {
        [LLSTRING(GarageDialog_Status_NoVehiclesInGarage)] call FUNC(showHint);
        while { dialog } do { closeDialog 1 };
    };

    [] call FUNC(dialogOnUpdateTOC);
    [false] call FUNC(dialogSetLoading);

    [{ ctrlSetFocus _this }, _dialog getVariable QGVAR(controls) get "treeView", 10] call CBA_fnc_execAfterNFrames;

    [A3OVG_EVENT_UI_DIALOG_DATA_LOADING_DONE] call EFUNC(core,triggerLocalEvent);

}, [_dialog, _garage]] spawn FUNC(dialogAwaitSync);

nil;
