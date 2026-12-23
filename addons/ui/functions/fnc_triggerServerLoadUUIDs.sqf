#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_triggerServerLoadUUIDs

Description:
    Function to request vehicle data from the server for a list of vehicle UUIDs.
    Sends a remoteExec to the server and waits for the response containing the
    vehicle data.

Parameters:
    0: _vehicleUUIDs - list of vehicle UUIDs <ARRAY>
    1: _treeView - Tree view control <CONTROL>
    2: _selectionPath - selected node path <ARRAY>
    3: _category - category name <STRING>

Optional:
    4: _callback - callback function when category data loaded <CODE>
    5: _callbackParams - parameters to pass to the callback function <ANY>

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(triggerServerLoadUUIDs),_dialog);
A3OVG_MAKE_SCHEDULED(FUNC(triggerServerLoadUUIDs));

if !assert(params[
    ["_vehicleUUIDs", nil, [[]]],
    ["_treeView", nil, [controlNull]],
    ["_selectionPath", nil, [[]]],
    ["_category", nil, [""]]
]) exitWith {};

private _waitUUID = [] call CBA_fnc_createUUID;
[_waitUUID, owner player, _vehicleUUIDs] remoteExecCall[QEFUNC(core,loadVehicleUUIDs), 2];

LOG_1("Sent vehicle UUIDs request to server as request %1",_waitUUID);

private _stamp = diag_tickTime;
private _result = waitUntil[{
    (isNil { uiNamespace getVariable QGVAR(dialog) }) ||
    (missionNamespace getVariable[_waitUUID, false] isEqualType [])
}, 10];

if (isNil { uiNamespace getVariable QGVAR(dialog) }) exitWith {
    LOG_1("Garage Dialog closed before vehicle UUIDs received from server (%1).",_waitUUID);
};

// Request timed out; clean up tree branch, show error
if (isNil "_result") exitWith {
    ERROR_1("Timed out waiting for vehicle UUIDs from server after %1 seconds.",diag_tickTime - _stamp);

    _treeView tvSetCurSel[-1];
    _treeView tvSetColor[_selectionPath, [1,0,0,1]];
    _treeView tvSetText[_selectionPath, _treeView getVariable QGVAR(loading) get _category];
    _treeView tvSetTooltip[_selectionPath, LLSTRING(GarageDialog_Status_ServerCategoryTimeout)];

    while { (_treeView tvCount _selectionPath) > 0 } do {
        _treeView tvDelete(_selectionPath + [0]);
    };
};

// Extract, store, signal completion
LOG_2("response to request %1 received from server after %2 seconds.",_waitUUID,diag_tickTime - _stamp);

private _data = missionNamespace getVariable _waitUUID;
private _vehicles = _dialog getVariable QGVAR(vehicles);

_data apply {
    if assert(VALIDATE_OBJECT(_x,QUOTE(DOUBLES(PREFIX,vehicle)))) then {
        _vehicles set[_x call["getUUID", []], _x];

        [A3OVG_EVENT_UI_VEHICLE_DATA_CHANGED, [_x]] call EFUNC(core,triggerLocalEvent);
    };
};

_treeView tvSetText[_selectionPath, _treeView getVariable QGVAR(loading) get _category];
_treeView getVariable QGVAR(loading) deleteAt _category;
_treeView getVariable QGVAR(loaded) set[_category, true];

private _callback = param[4, nil, [{}]];
private _callbackParams = param[5, nil];

if (!isNil "_callback") then {
    [_callback, RETNIL(_callbackParams)] call CBA_fnc_directCall;
};

nil;
