#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTabPylonsOnMagazineSelect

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
TRACE_1(QFUNC(dialogTabPylonsOnMagazineSelect),_this);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_selectedIndex", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _display = ctrlParent _control;
private _tabHostCtrl = ctrlParentControlsGroup _control;
private _pylonIndex = _control getVariable QGVAR(index);
private _pylonMagazine = _control lbData _selectedIndex;
private _previousIndex = _control getVariable [QGVAR(previousIndex), 0];
_control setVariable [QGVAR(previousIndex), _selectedIndex];

TRACE_3(QFUNC(dialogTabPylonsOnLoad),_pylonIndex,_pylonMagazine,_selectedIndex);
_display getVariable QGVAR(pylonMagazines) set[_pylonIndex, _pylonMagazine];

// Don't do the whole selection spiel if it's a mirrored combo box
if !(ctrlEnabled _control) exitWith {};

// Mimic 3DEN pylons UI behaviour of selecting the custom preset if a different magazine is selected
if (_selectedIndex != _previousIndex) then {
    private _ctrlPresets = _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;
    _ctrlPresets lbSetCurSel 0;
};

// Handle selecting the same magazine on the mirrored combo box
if (cbChecked (_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_CHECKBOX_TAB_PYLONS_MIRROR)) then {
    private _pylonIndex = _control getVariable QGVAR(index);

    {
        _x params["_comboMirrored","_mirroredIndex"];

        if (_mirroredIndex == _pylonIndex) exitWith {
            _comboMirrored lbSetCurSel _selectedIndex;
        };
    } forEach (_tabHostCtrl getVariable QGVAR(controls));
};

nil;
