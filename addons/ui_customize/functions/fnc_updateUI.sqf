#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_updateUI

Description:
    Update color selection, model customization

Parameters:
    0: _display - Dialog display <DISPLAY>
    1: _tabHostCtrl - Tab host control <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(updateUI),_this);

if !assert(params[
    ["_display", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};

if !assert(!isNull _display) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private _vehicle = _display getVariable QEGVAR(ui,vehicle);

if (isNil "_vehicle") exitWith {};

private _controls = _display getVariable QEGVAR(ui,controls);
private _data = _vehicle get "_serialized";
private _vehicleClass = _data get "class";
private _customization = _data get "custom";
private _textureData = _customization select 0;
private _colors = configProperties[configFile >> "CfgVehicles" >> _vehicleClass >> "TextureSources"] apply {
    [getText(_x >> "displayName"), [configName _x, getText(_x >> "displayName")]]
};

_textureData params[["_texture", nil, [""]]];

TRACE_1(QFUNC(updateUI),_vehicleClass);

private["_control"];

_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PREVIEW_COLORS;
lbClear _control;

_controls get "customizeGroupColors" ctrlShow(_colors isNotEqualTo []);
if (_colors isEqualTo []) exitWith {};

_colors sort true;

_colors apply { _x select -1 } apply {
    _x params["_className","_displayName"];

    private _index = _control lbAdd _displayName;
    _control lbSetData[_index, _className];

    if (!isNil "_texture" && { _texture isEqualTo _className }) then {
        _control lbSetCurSel _index;
    };
};

nil;
