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
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogButtonSelectOnClicked),_display);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _vehicle = _display getVariable QGVAR(vehicle);
if !assert(!isNil "_vehicle") exitWith {};

private _uuid = _vehicle call["getUUID", []];

if ([_uuid] call EFUNC(core,isMutexLocked)) exitWith {
    [A3OVG_EVENT_UI_PUSHSTATUS, [format[LLSTRING(VehicleSelectDeniedMutex), _vehicle get "displayName"], true]] call EFUNC(core,localEvent);
};

[_uuid, player] remoteExecCall[QEFUNC(core,setMutex), 2];

private _pylons = _display getVariable QGVAR(pylonMagazines);

[
    LLSTRING(VehicleSelectAwaitMutex),
    {
        params["_uuid"];

        [_uuid] call EFUNC(core,isMutexLocked);
    },
    {
        TRACE_1(QFUNC(dialogButtonSelectOnClicked),_this);
        params["_uuid","_vehicle","_pylons"];

        while { dialog } do { closeDialog 0 };

        [createHashMapFromArray[
            ["_pp", QUOTE(DOUBLES(PREFIX,pp_visual)), [""]],
            ["_pylons", _pylons],
            ["_vehicle", _vehicle]
        ]] call EFUNC(core,vehicleSelect);
    },
    [_uuid, _vehicle, +RETDEF(_pylons,[])]
] call FUNC(dialogWaitUntilTrue);

nil;
