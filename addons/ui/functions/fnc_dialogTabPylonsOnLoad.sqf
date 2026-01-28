#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTabPylonsOnLoad

Description:
    Initialize pylons tab group host control

Parameters:
    0: _tabHostCtrl - Tab host control <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE_WAIT_FOR_DISPLAY(QFUNC(dialogTabPylonsOnLoad),_display);

#define ICON_JETS "\a3\data_f_jets\logos\jets_logo_small_ca.paa"

if !assert(params[
    ["_tabHostCtrl", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private["_control"];

// Preset selection handler. Outside everything else, because control isn't
// dynamically created like the combos.
_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;
_control ctrlAddEventHandler["LBSelChanged", {
    params["_control","_selectedIndex"];

    private _controlGroup = ctrlParentControlsGroup _control;
    private _controls = _controlGroup getVariable[QGVAR(controls), []];
    private _presetMagazines = _control getVariable str _selectedIndex;

    {
        _x params["_combo"];
        private _magazine = _presetMagazines param[_forEachIndex, ""];

        for "_index" from 0 to (lbSize _combo - 1) do {
            if (_combo lbData _index == _magazine) exitWith {
                _combo lbSetCurSel _index;
            };
        };
    } forEach _controls;
}];

// Mirror checkbox handler; also outside everything else. Same reason as above.
_control = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_CHECKBOX_TAB_PYLONS_MIRROR;
_control ctrlAddEventHandler["CheckedChanged", {
    params["_ctrlMirror","_checked"];

    private _controlGroup = ctrlParentControlsGroup _ctrlMirror;
    [_controlGroup, _checked] call FUNC(dialogTabPylonsOnMirror);
}];

[A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, {
    A3OVG_UI_FUNCTION_PREAMBLE(A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED,_display);

    private _control = _display displayCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PYLONS;
    private _controlGroup = ctrlParentControlsGroup _control;
    private _ctrlPresets = _controlGroup controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;

    allControls _controlGroup apply { ctrlDelete _x };

    lbClear _ctrlPresets;
    _control ctrlSetText "#(argb,8,8,3)color(0,0,0,0)";
    _controlGroup ctrlShow false;
    _controlGroup setVariable[QGVAR(controls), []];
    _display setVariable[QGVAR(pylonMagazines), nil];

    private _vehicle = _display getVariable QGVAR(vehicle);
    if (isNil "_vehicle") exitWith { [IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW] spawn FUNC(dialogSwitchToTab) };

    private _aircraft = _vehicle get "_className";
    if !(_aircraft isKindOf "Air") exitWith { [IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW] spawn FUNC(dialogSwitchToTab) };

    private _config = configFile >> "CfgVehicles" >> _aircraft;
    private _pylonsConfig = _config >> "Components" >> "TransportPylonsComponent";
    private _cfgMagazines = configFile >> "CfgMagazines";
    private _currentMagazines = _vehicle get "_serialized" get "weaponry" get "pylons" apply { _x select 3 };
    private _configIndex = -1;

    _display setVariable[QGVAR(pylonMagazines), _currentMagazines];

    ctrlPosition _control params["_pictureX", "_pictureY", "_pictureW", "_pictureH"];

    _control ctrlSetText getText(_pylonsConfig >> "uiPicture");

    private _controls = configProperties[_pylonsConfig >> "Pylons", "isClass _x"] apply {
        INC(_configIndex);

        private _uiPos = getArray(_x >> "UIposition") apply {
            if (_x isEqualType "") then { call compile _x } else { _x }
        };

        _uiPos params["_uiPosX","_uiPosY"];

        private _posX = _pictureX + _uiPosX * _pictureW * SCALE_FACTOR_X;
        private _posY = _pictureY + _uiPosY * _pictureH * SCALE_FACTOR_Y;

        private _mirroredIndex = getNumber(_x >> "mirroredMissilePos") - 1;
        private _combo = _display ctrlCreate["RscCombo", -1, _controlGroup];
        _combo ctrlSetPosition[_posX, _posY, safeZoneW * 0.1, lineHeight];
        _combo ctrlCommit 0;

        _combo setVariable[QGVAR(index), _configIndex];

        _combo lbAdd localize "STR_3DEN_Attributes_PylonEmpty_text";
        _combo lbSetCurSel 0;

        // Get compatible magazines and sort them alphabetically by name
        private _magazines = _aircraft getCompatiblePylonMagazines configName _x apply {
            [getText(_cfgMagazines >> _x >> "displayName"), getText(_cfgMagazines >> _x >> "descriptionShort"), _x]
        };

        _magazines sort true;

        // Add compatible magazines to the combo box and select the current one
        private _currentMagazine = _currentMagazines select _configIndex;

        _magazines apply {
            _x params["_name","_tooltip","_magazine"];

            private _index = _combo lbAdd _name;
            _combo lbSetTooltip[_index, _tooltip];
            _combo lbSetData[_index, _magazine];

            if (_magazine == _currentMagazine) then {
                _combo lbSetCurSel _index;
            };
        };

        _combo ctrlAddEventHandler["LBSelChanged", {
            params["_control","_selectedIndex"];
            private _display = ctrlParent _control;
            private _pylonIndex = _control getVariable QGVAR(index);
            private _pylonMagazine = _control lbData _selectedIndex;

            TRACE_3(QFUNC(dialogTabPylonsOnLoad),_pylonIndex,_pylonMagazine,_selectedIndex);
            _display getVariable QGVAR(pylonMagazines) set[_pylonIndex, _pylonMagazine];
        }];

        [_combo, _mirroredIndex];
    };

    // Set controls reference variable in control host group
    _controlGroup setVariable[QGVAR(controls), _controls];

    // Add the aircraft's pylons presets to the presets combo box
    _ctrlPresets lbAdd localize "STR_Radio_Custom";
    _ctrlPresets lbSetPicture[0, ICON_JETS];
    _ctrlPresets lbSetCurSel 0;

    configProperties[_pylonsConfig >> "Presets", "isClass _x"] apply {
        private _index = _ctrlPresets lbAdd getText(_x >> "displayName");
        _ctrlPresets lbSetPicture[_index, ICON_JETS];
        _ctrlPresets setVariable[str _index, getArray(_x >> "attachment")];
    };

    _controlGroup ctrlShow true;
}] call FUNC(subscribeToEvent);

nil;
