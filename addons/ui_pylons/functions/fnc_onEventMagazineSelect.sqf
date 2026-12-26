#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onEventMagazineSelect

Description:
    Handle magazine selection for pylon loadout selections.

Parameters:
    0: _control - Pylon loadout control <CONTROL>
    1: _selectedIndex - Selected magazine index <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventMagazineSelect),_dialog);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_selectedIndex", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);
private _tabHostCtrl = _controls get "pylonsDynamicPylonsHostCtrl";
private _pylonIndex = _control getVariable QGVAR(index);
private _pylonMagazine = _control lbData _selectedIndex;
private _previousIndex = _control getVariable[QGVAR(previousIndex), 0];
_control setVariable [QGVAR(previousIndex), _selectedIndex];

TRACE_3(QFUNC(onEventMagazineSelect),_pylonIndex,_pylonMagazine,_selectedIndex);
_dialog getVariable QGVAR(pylonMagazines) set[_pylonIndex, _pylonMagazine];

// Don't do the whole selection spiel if it's a mirrored combo box
if !(ctrlEnabled _control) exitWith {};

// Mimic 3DEN pylons UI behaviour of selecting the custom preset if a different magazine is selected
if (_selectedIndex != _previousIndex) then {
    private _ctrlPresets = _controls get "pylonsComboPresets";
    _ctrlPresets lbSetCurSel 0;
};

// Handle selecting the same magazine on the mirrored combo box
if (cbChecked(_controls get "pylonsCheckMirror")) then {
    private _pylonIndex = _control getVariable QGVAR(index);

    _tabHostCtrl getVariable QGVAR(controls) apply {
        _x params["_comboMirrored","_mirroredIndex"];

        if (_mirroredIndex == _pylonIndex) then {
            _comboMirrored lbSetCurSel _selectedIndex;
            break;
        };
    };
};

nil;
