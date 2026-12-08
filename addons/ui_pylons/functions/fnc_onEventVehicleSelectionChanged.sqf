#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onEventVehicleSelectionChanged

Description:
    Event handler for vehicle selection change in UI.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventVehicleSelectionChanged),_display);

#define ICON_JETS "\a3\data_f_jets\logos\jets_logo_small_ca.paa"

private _controls = _display getVariable QEGVAR(ui,controls);

private _aircraftPicture = _controls get "pylonsAircraftPicture";
private _controlGroup = _controls get "pylonsDynamicPylonsHostCtrl";
private _ctrlPresets = _controls get "pylonsComboPresets";

allControls _controlGroup apply { ctrlDelete _x };

lbClear _ctrlPresets;
_aircraftPicture ctrlSetText "#(argb,8,8,3)color(0,0,0,0)";
_controlGroup setVariable[QGVAR(controls), []];
_display setVariable[QGVAR(pylonMagazines), nil];

private _vehicle = _display getVariable QEGVAR(ui,vehicle);
if (isNil "_vehicle") exitWith {};

private _aircraft = _vehicle get "_className";

private _config = configFile >> "CfgVehicles" >> _aircraft;
private _pylonsConfig = _config >> "Components" >> "TransportPylonsComponent";
private _cfgMagazines = configFile >> "CfgMagazines";
private _currentMagazines = _vehicle get "_serialized" get "weaponry" get "pylons" apply { _x select 3 };
private _configIndex = -1;
private _doMirror = cbChecked(_controls get "pylonsCheckMirror");

_display setVariable[QGVAR(pylonMagazines), _currentMagazines];

ctrlPosition _aircraftPicture params["_pictureX", "_pictureY", "_pictureW", "_pictureH"];

_aircraftPicture ctrlSetText getText(_pylonsConfig >> "uiPicture");
TRACE_2(QFUNC(onEventVehicleSelectionChanged),_aircraft,getText(_pylonsConfig >> "uiPicture"));

private _pylonControls = configProperties[_pylonsConfig >> "Pylons", "isClass _x"] apply {
    INC(_configIndex);

    private _uiPos = getArray(_x >> "UIposition") apply {
        if (_x isEqualType "") then { call compile _x } else { _x }
    };

    _uiPos params["_uiPosX","_uiPosY"];

    private _posX = _pictureX + _uiPosX * _pictureW * SCALE_FACTOR_X;
    private _posY = _pictureY + _uiPosY * _pictureH * SCALE_FACTOR_Y;

    LOG_3("pylon #%1: %2 --> %3",_configIndex,_uiPos,[ARR_2(_posX,_posY)]);

    private _mirroredIndex = getNumber(_x >> "mirroredMissilePos") - 1;
    private _combo = _display ctrlCreate["RscCombo", -1, _controlGroup];
    //_combo ctrlSetPosition[_posX, _posY, 6 * UI_GRID_W, UI_LINE_HEIGHT];
    _combo ctrlSetPosition[_posX, _posY, 14 * pixelGrid * pixelW, 2.5 * pixelGrid * pixelH];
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

    _combo ctrlAddEventHandler["LBSelChanged", LINKFUNC(onEventMagazineSelect)];

    [_combo, _mirroredIndex];
};

// Set controls reference variable in control host group
_controlGroup setVariable[QGVAR(controls), _pylonControls];

// Handle mirror state if required
[_controls get "pylonsCheckMirror", [0, 1] select _doMirror] call FUNC(onEventMirrorToggle);

// Add the aircraft's pylons presets to the presets combo box
_ctrlPresets lbAdd localize "STR_Radio_Custom";
_ctrlPresets lbSetPicture[0, ICON_JETS];
_ctrlPresets lbSetCurSel 0;

configProperties[_pylonsConfig >> "Presets", "isClass _x"] apply {
    private _index = _ctrlPresets lbAdd getText(_x >> "displayName");
    _ctrlPresets lbSetPicture[_index, ICON_JETS];
    _ctrlPresets setVariable[str _index, getArray(_x >> "attachment")];
};

nil;
