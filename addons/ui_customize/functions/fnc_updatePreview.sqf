#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_updatePreview

Description:
    Update the preview of the vehicle in the customization dialog

Parameters:

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(updatePreview),_dialog);

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);
if (isNil "_vehicle") exitWith {};

private _previewVehicle = uiNamespace getVariable[QGVAR(previewVehicle), objNull];

if !isNull(_previewVehicle) then {
    attachedObjects _previewVehicle apply {
        detach _x;
        deleteVehicle _x;
    };
    deleteVehicle _previewVehicle;
    uiNamespace setVariable[QGVAR(previewVehicle), nil];
};

private _data = _vehicle call["getSerialized", []];

if !assert((!isNil "_data") && { _data isEqualType createHashMap}) exitWith {};

_previewVehicle = (_data get "class") createVehicleLocal[0,0,0];
_previewVehicle enableSimulation false;
_previewVehicle allowDamage false;
_previewVehicle setPosASL[0, 0, 100000];
_previewVehicle setVectorUp[0, 0, 1];
([_previewVehicle] + (_data get "custom")) call BIS_fnc_initVehicle;

_dialog setVariable[QGVAR(customization), _data get "custom"];

uiNamespace setVariable[QGVAR(previewVehicle), _previewVehicle];

[A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, []] call CBA_fnc_localEvent;

nil;
