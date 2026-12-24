#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogButtonSelectOnClicked

Description:
    Handler for when the "Select" button is clicked in the dialog.

Parameters:
    0: _control - Button control <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogButtonSelectOnClicked),_dialog);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _vehicle = _dialog getVariable QGVAR(vehicle);
if !assert(!isNil "_vehicle") exitWith {};

private _uuid = _vehicle call["getUUID", []];

if ([_uuid] call EFUNC(core,isMutexLocked)) exitWith {
    [A3OVG_EVENT_UI_PUSHSTATUS, [format[LLSTRING(VehicleSelectDeniedMutex), _vehicle call["getDisplayName", []]], true]] call EFUNC(core,triggerLocalEvent);
};

private _result = ["canVehicleUngarage", [_vehicle, player]] call EFUNC(core,runCallbackVerbose);
if (!isNil "_result") exitWith {
    [_result] call EFUNC(ui,showHint);
    LOG_3("%1(): un-garaging of ""%2"" declined by callback: %3",QFUNC(dialogButtonSelectOnClicked),_vehicle,_result);
};

[_uuid, player] remoteExecCall[QEFUNC(core,setMutex), 2];

[
    LLSTRING(VehicleSelectAwaitMutex),
    {
        params["_uuid"];

        [_uuid] call EFUNC(core,isMutexLocked);
    },
    {
        TRACE_1(QFUNC(dialogButtonSelectOnClicked),_this);
        params["_uuid","_vehicle"];

        private _request = createHashMapFromArray[
            ["_pp", QUOTE(DOUBLES(PREFIX,pp_visual))],
            ["_vehicle", _vehicle]
        ];

        [A3OVG_EVENT_UI_VEHICLE_SELECTED_PLACEMENT, [_vehicle, _request]] call EFUNC(core,triggerLocalEvent);

        while { dialog } do { closeDialog 1 };
        [_request] call EFUNC(core,vehicleSelect);
    },
    [_uuid, _vehicle]
] call FUNC(dialogWaitUntilTrue);

nil;
