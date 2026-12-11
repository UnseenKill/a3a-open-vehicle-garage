#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onControlActivated

Description:
    Called when this addon's "dialog" (controls group) tab control is activated

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was activated <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlActivated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED ctrlShow !isPiPEnabled;
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP ctrlShow isPiPEnabled;

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _camera = if !(isNil { uiNamespace getVariable QGVAR(cameraPiP) }) then {
    uiNamespace getVariable QGVAR(cameraPiP);
} else {
    private _cam = "camera" camCreate[0,0,0];
    private _light = "#lightpoint" createVehicleLocal[0,0,0];

    _light setLightColor[1,1,1];
    _light setLightBrightness 1.5;
    _light setLightAmbient[1,1,1];
    _light setLightDayLight true;
    _light lightAttachObject[_cam, [0,0,0]];

    _cam cameraEffect ["internal", "back", "rtt"];
    "rtt" setPiPEffect [0];

    _controls get "customizePicPip" ctrlSetText "#(argb,512,512,1)r2t(rtt,1.0)";

    _cam;
};

uiNamespace setVariable[QGVAR(cameraPiP), _camera];

[] call FUNC(updatePreview);
[_dialog, _tabHostCtrl] call FUNC(updateUI);

nil;
