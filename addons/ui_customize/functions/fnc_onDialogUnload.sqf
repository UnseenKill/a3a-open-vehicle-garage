#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onDialogUnload

Description:
    Handle cleanup when the customization dialog is unloaded

Parameters:
    0: _display - the display being unloaded <DISPLAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogUnload),_this);

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _display) exitWith {};

private _camera = uiNamespace getVariable QGVAR(cameraPiP);
if !(isNil "_camera") then {
    TRACE_1(QFUNC(dialogOnUnload),_camera);
    _camera cameraEffect["terminate", "back"];
    camDestroy _camera;
    uiNamespace setVariable[QGVAR(cameraPiP), nil];
};

private _vehicle = uiNamespace getVariable[QGVAR(previewVehicle), objNull];
if !(isNull _vehicle) then {
    TRACE_1(QFUNC(dialogOnUnload),_vehicle);
    deleteVehicle _vehicle;
    uiNamespace setVariable[QGVAR(previewVehicle), nil];
};

nil;
