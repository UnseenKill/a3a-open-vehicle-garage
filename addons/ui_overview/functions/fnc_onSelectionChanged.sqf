#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_overview_fnc_onSelectionChanged

Description:
    Handle vehicle selection change in the overview UI

Parameters:

Optional:
    0: _vehicle - New UI selected vehicle (can be `nil`) <HASHMAP>

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(A3OVG_EVENT_UI_VEHICLE_SELECTION_CHANGED,_dialog);

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _vehicle = param[0, nil];

allControls(_controls get "previewTabHostCtrl") apply {
    _x ctrlShow !(isNil "_vehicle");
};

if (isNil "_vehicle") exitWith {};

private _uuid = _vehicle call["getUUID", []];
private _data = _dialog getVariable QEGVAR(ui,toc) get _uuid;

if !assert(!isNil "_data") exitWith {};

private _class = _data get "class";
private _config = configFile >> "CfgVehicles" >> _class;

if !assert(isClass _config) exitWith {};

// Vehicle display name
private _displayName = [];

if (isText(_config >> "picture") && { getText(_config >> "picture") isNotEqualTo "" }) then {
    _displayName pushBack image getText(_config >> "picture");
    _displayName pushBack parseText "&#160;";
};

_displayName pushBack parseText format["<t size='1.75'>%1</t>", _vehicle call["getDisplayName", []]];

// Vehicle attribution
private _info = [_config] call EFUNC(util,getClassModInfo);
private _credit = [];

_credit pushBack parseText format["<t size='1.33'>%1&#160;</t>", LLSTRING(GarageDialog_PreviewCredit_Label)];

if (isNil { _info get "logo" }) then {
    _controls get "previewVehicleAuthorLogo" ctrlShow false;
} else {
    _controls get "previewVehicleAuthorLogo" ctrlShow true;
    _controls get "previewVehicleAuthorLogo" ctrlSetText(_info get "logo");
};

_credit pushBack parseText format["<t size='1.33'>%1</t>", _info get "author"];

// Vehicle dynamic info
[_controls get "previewVehicleTextHost", _uuid] call FUNC(createVehicleDynamicInfo);

// Update UI
_controls get "previewVehicleName" ctrlSetStructuredText composeText _displayName;
_controls get "previewVehicleCredit" ctrlSetStructuredText composeText _credit;
_controls get "previewVehicleEditorPreview" ctrlSetText getText(_config >> "editorPreview");

if (_vehicle call["getDisplayName", []] isEqualTo getText(_config >> "displayName")) then {
    _controls get "previewVehicleName" ctrlSetTextColor[1, 1, 1, 1];
    _controls get "previewVehicleName" ctrlSetTooltip "";
} else {
    _controls get "previewVehicleName" ctrlSetTextColor[1, 0.8, 0.4, 1];
    _controls get "previewVehicleName" ctrlSetTooltip format[LLSTRING(Rename_OriginalName), getText(_config >> "displayName")];
};

nil;
