#define PREAMBLE_TRACE_NO_ARGS
#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogAwaitSync

Description:
    Wait until client garage singleton is synchronized with server.

Parameters:
    0: _callback - Code to execute once sync is complete <CODE>

Optional:
    1: _params - Parameters to pass to callback code <ARRAY>

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogAwaitSync),_dialog);
A3OVG_MAKE_SCHEDULED(FUNC(dialogAwaitSync));

if !assert(params[
    ["_callback", nil, [{}]]
]) exitWith {};

private _parameters = param[1, [], [[]]];

private _garage = _dialog getVariable QGVAR(garage);
private _stamp = diag_tickTime;
private _loadSuccess = false;
private _ctrl = _dialog getVariable QGVAR(controls) get "waitTab";
private _n = 1;
private _longWait = false;

_ctrl ctrlSetFade 0.5;
_ctrl ctrlCommit 0.75;

while { !(_loadSuccess) } do {
    if (ctrlCommitted _ctrl) then {
        _n = [1, 0] select _n;
        _ctrl ctrlSetFade([0, 0.5] select _n);
        _ctrl ctrlCommit 0.75;
    };

    uiSleep 0.5;

    if (isNil { uiNamespace getVariable QGVAR(dialog) }) then {
        LOG("Garage Dialog closed before sync await.");
        break;
    };

    _loadSuccess = !(_garage call["isStale", []]);

    if ((diag_tickTime - _stamp) > 5) then {
        WARNING_1("Waiting a long time for vehicle TOC from server: %1 seconds.",diag_tickTime - _stamp);
        
        if !(_longWait) then {
            [A3OVG_EVENT_UI_PUSHSTATUS, [LLSTRING(GarageDialog_Status_WaitingForServerTOC), true, 0]] call EFUNC(core,triggerLocalEvent);
            _longWait = true;
        };
    };

    if ((diag_tickTime - _stamp) > 15) then {
        ERROR_1("Timed out waiting for vehicle TOC from server after %1 seconds.",diag_tickTime - _stamp);
        [LLSTRING(GarageDialog_Status_ServerTOCTimeout)] call FUNC(showHintSingle);
        while { dialog } do { closeDialog 1 };
    };
};

if !(_loadSuccess) exitWith {};

_parameters call _callback;

nil;
