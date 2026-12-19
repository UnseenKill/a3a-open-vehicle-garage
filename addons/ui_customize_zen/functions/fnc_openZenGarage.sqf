#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_openZenGarage

Description:
    Opens Zeus Enhanced Garage to customize vehicle in full screen

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(openZenGarage),_dialog);

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);

if !assert(!isNil "_vehicle") exitWith {};

private _display = [] call (uiNamespace getVariable "BIS_fnc_displayMission");

missionNamespace setVariable["zen_garage_center", _vehicle];
missionNamespace setVariable["zen_garage_curatorCameraData", [getPosASL player, [vectorDir player, vectorUp player]]];

_display createDisplay "zen_garage_display";

private _buttonApplyToAll = findDisplay 10500 displayCtrl 341;
if !(isNull _buttonApplyToAll) then {
    _buttonApplyToAll ctrlEnable false;
};

// Init tracking variables
missionNamespace setVariable["zen_garage_mouseButtons", [[], []]];
missionNamespace setVariable["zen_garage_interfaceShown", true];
missionNamespace setVariable["zen_garage_visionMode", 0];

// Init display elements
[] call zen_garage_fnc_showVehicleInfo;
[] call zen_garage_fnc_populateLists;

// Open garage with previously selected tab
[-1, true] call zen_garage_fnc_onTabSelect;

// Create the camera
missionNamespace setVariable["zen_garage_camHelper", "Logic" createVehicleLocal [0, 0, 0]];
missionNamespace getVariable "zen_garage_camHelper" attachTo [_vehicle, [0, 0, -1]];

missionNamespace setVariable["zen_garage_camera", "camera" camCreate ASLToAGL getPosASL _vehicle];
missionNamespace getVariable "zen_garage_camera" cameraEffect ["internal", "back"];
missionNamespace getVariable "zen_garage_camera" camPrepareFocus [-1, -1];
missionNamespace getVariable "zen_garage_camera" camPrepareFov 0.35;
missionNamespace getVariable "zen_garage_camera" camCommitPrepared 0;

showCinemaBorder false;

// Reset camera zoom
[nil, 0] call zen_garage_fnc_onMouseZChanged;

// Add camera update handler
missionNamespace setVariable["zen_garage_camDraw3D", addMissionEventHandler ["Draw3D", {call zen_garage_fnc_updateCamera}]];

nil;
