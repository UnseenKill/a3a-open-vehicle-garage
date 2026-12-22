#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_updateUI

Description:
    Update color selection, model customization

Parameters:
    0: _dialog - Dialog display <DISPLAY>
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
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};

if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private _vehicle = _dialog getVariable QEGVAR(ui,vehicle);

if (isNil "_vehicle") exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _data = _vehicle call["getSerialized", []];
private _vehicleClass = _data get "class";
private _customization = _data get "custom";

TRACE_2(QFUNC(updateUI),_vehicleClass,_customization);

private["_control"];

// Customize colors
_control = _controls get "customizeListColors";
lbClear _control;

private _textureData = _customization select 0;
private _colors = configProperties[configFile >> "CfgVehicles" >> _vehicleClass >> "TextureSources"] apply {
    [getText(_x >> "displayName"), [configName _x, getText(_x >> "displayName")]]
};

_textureData params[["_texture", nil, [""]]];

_controls get "customizeGroupColors" ctrlShow(_colors isNotEqualTo []);
if (_colors isNotEqualTo []) then {
    _colors sort true;

    _colors apply { _x select -1 } apply {
        _x params["_className","_displayName"];

        private _index = _control lbAdd _displayName;
        _control lbSetData[_index, _className];

        if (!isNil "_texture" && { _texture isEqualTo _className }) then {
            _control lbSetCurSel _index;
        };
    };
};

// Customize components
_control = _controls get "customizeListComponents";
lnbClear _control;

private _components = configProperties[configFile >> "CfgVehicles" >> _vehicleClass >> "animationSources"] select {
    getText(_x >> "displayName") isNotEqualTo "";
} apply {
    [getText(_x >> "displayName"), [configName _x, getText(_x >> "displayName")]]
};

private _animSources = createHashMap;
private _customAnim = +(_customization select 1);

while { _customAnim isNotEqualTo [] } do {
    _customAnim deleteAt[0, 1] params["_source","_state"];
    _animSources set[_source, _state > 0];
};

TRACE_1(QFUNC(updateUI),_animSources);
uiNamespace getVariable QGVAR(previewVehicle) setVariable[QGVAR(customization), _animSources];

_controls get "customizeGroupComponents" ctrlShow(_components isNotEqualTo []);
if (_components isNotEqualTo []) then {
    _components sort true;

    _components apply { _x select -1 } apply {
        _x params["_className","_displayName"];

        private _index = _control lnbAddRow[_displayName];
        _control lnbSetData[[_index, 0], _className];

        if (_animSources getOrDefault[_className, false]) then {
            _control lnbSetPicture[[_index, 0], QPATHTOEF(ui,icons\checkbox-1.paa)];
        } else {
            _control lnbSetPicture[[_index, 0], QPATHTOEF(ui,icons\checkbox-0.paa)];
        };
    };
};

nil;
