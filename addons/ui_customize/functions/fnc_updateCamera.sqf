#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3a_ui_customize_fnc_updateCamera

Description:
    A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA event handler

Parameters:

Optional:
    0: _delta - view axes delta (default: [0,0,0]) <ARRAY>
    1: _cameraCommitTime - argument to `cameraCommit` (default: 0) <SCALAR>

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(updateCamera),_dialog);

private _camera = uiNamespace getVariable QGVAR(cameraPiP);
private _controls = _dialog getVariable QEGVAR(ui,controls);
private _camViewParams = _controls get "customizePicPip" getVariable QGVAR(camera);
private _camDelta = param[0, [0,0,0], [[]]];
private _camCommit = param[1, 0, [0]];

private _camView = _camViewParams vectorAdd _camDelta;
_controls get "customizePicPip" setVariable[QGVAR(camera), _camView];

_camView params[
    ["_viewX", nil, [0]],
    ["_viewY", nil, [0]],
    ["_viewDist", nil, [0]]
];

TRACE_2(QFUNC(updateCamera),_camView,_camCommit);

private _previewVehicle = uiNamespace getVariable QGVAR(previewVehicle);
private _boundingBox = 0 boundingBoxReal _previewVehicle;
private _pos = [[(_boundingBox select 2) * _viewDist, 0, 0], _viewY, 1] call BIS_fnc_rotateVector3D;
_pos = [_pos, _viewX] call BIS_fnc_rotateVector2D;
_pos = _previewVehicle modelToWorldWorld _pos;

_camera camSetPos _pos;
_camera camSetTarget getPos _previewVehicle;
_camera camCommit _camCommit;

nil;
