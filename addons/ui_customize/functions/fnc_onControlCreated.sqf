#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onControlCreated

Description:
    Called when this addon's "dialog" (controls group) is created

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was created <CONTROL>
    2: _idc - Control IDC <NUMBER>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlCreated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]],
    ["_idc", nil, [0]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED ctrlShow !isPiPEnabled;
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP ctrlShow isPiPEnabled;
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP setVariable[QGVAR(camera), [30, 20, 1.15]];

_controls set["customizeGroupColors", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_GROUP_COLORS];
_controls set["customizeGroupComponents", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_GROUP_COMPONENTS];
_controls set["customizeListColors", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PREVIEW_COLORS];
_controls set["customizeListComponents", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_LIST_COMPONENTS];
_controls set["customizePicPip", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP];
_controls set["customizeTabHostCtrl", _tabHostCtrl];

private["_combo","_control"];

// Color customization: listbox & browse buttons
_combo = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PREVIEW_COLORS;
_combo ctrlAddEventHandler["LBSelChanged", {
    params["_control", "_selectedIndex"];

    private _previewVehicle = uiNamespace getVariable QGVAR(previewVehicle);
    if (isNil "_previewVehicle") exitWith {};

    private _customization = [_previewVehicle] call BIS_fnc_getVehicleCustomization;
    _customization select 0 set[0, _control lbData _selectedIndex];
    ([_previewVehicle] + _customization) call BIS_fnc_initVehicle;

    private _dialog = ctrlParent _control;
    _dialog setVariable[QGVAR(customization), _customization];
}];

private _changeToColor = {
    params["_control"];
    private _delta = _control getVariable QGVAR(colorIndexDelta);
    private _combo = _control getVariable QGVAR(combo);
    private _selectedIndex = lbCurSel _combo;

    if (_delta < 0 && _selectedIndex == 0) exitWith {
        _combo lbSetCurSel ((lbSize _combo) - 1);
    };

    if (_delta > 0 && _selectedIndex == ((lbSize _combo) - 1)) exitWith {
        _combo lbSetCurSel 0;
    };

    _combo lbSetCurSel(_selectedIndex + _delta);
};

_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_TAB_PREVIEW_PREV_COLOR;
_control setVariable[QGVAR(colorIndexDelta), -1];
_control setVariable[QGVAR(combo), _combo];
_control ctrlAddEventHandler["ButtonClick", _changeToColor];

_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_TAB_PREVIEW_NEXT_COLOR;
_control setVariable[QGVAR(colorIndexDelta), 1];
_control setVariable[QGVAR(combo), _combo];
_control ctrlAddEventHandler["ButtonClick", _changeToColor];

// Component customization: listbox
_control = _controls get "customizeListComponents";
_control ctrlAddEventHandler["LBDblClick", {
    params["_control", "_selectedIndex"];

    private _className = _control lnbData[_selectedIndex, 0];
    private _dialog = ctrlParent _control;
    private _previewVehicle = uiNamespace getVariable QGVAR(previewVehicle);
    private _customization = _previewVehicle getVariable QGVAR(customization);
    private _bisCustomization = [_previewVehicle] call BIS_fnc_getVehicleCustomization;

    if (_customization getOrDefault[_className, false]) then {
        _customization set[_className, false];
        _control lnbSetPicture[[_selectedIndex, 0], QPATHTOEF(ui,icons\checkbox-0.paa)];
    } else {
        _customization set[_className, true];
        _control lnbSetPicture[[_selectedIndex, 0], QPATHTOEF(ui,icons\checkbox-1.paa)];
    };

    TRACE_3("LBDblClick",_this,_className,_customization);

    _bisCustomization = [_bisCustomization select 0, flatten(_customization apply {
        [_x, parseNumber _y];
    })];

    ([_previewVehicle] + _bisCustomization) call BIS_fnc_initVehicle;
    _dialog setVariable[QGVAR(customization), _bisCustomization];
}];

#define CAM_COMMIT_DELAY 0.5

// Rotate buttons
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_ROTATE_CCW ctrlAddEventHandler["ButtonClick", {
    [A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, [[-22.5, 0, 0], CAM_COMMIT_DELAY]] call CBA_fnc_localEvent;
}];

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_ROTATE_CW ctrlAddEventHandler["ButtonClick", {
    [A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, [[22.5, 0, 0], CAM_COMMIT_DELAY]] call CBA_fnc_localEvent;
}];

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_ROTATE_PITCH_DOWN ctrlAddEventHandler["ButtonClick", {
    [A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, [[0, 5, 0], CAM_COMMIT_DELAY]] call CBA_fnc_localEvent;
}];

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_BTN_ROTATE_PITCH_UP ctrlAddEventHandler["ButtonClick", {
    [A3OVG_EVENT_UI_CUSTOMIZE_UPDATE_CAMERA, [[0, -5, 0], CAM_COMMIT_DELAY]] call CBA_fnc_localEvent;
}];

nil;
