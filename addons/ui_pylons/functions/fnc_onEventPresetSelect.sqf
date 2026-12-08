#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onEventPresetSelect

Description:
    Handle preset selection for pylon loadout selections.

Parameters:
    0: _control - Presets combo <CONTROL>
    1: _selectedIndex - Selected index <NUMBER>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventPresetSelect),_display);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_selectedIndex", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _controls = _display getVariable QEGVAR(ui,controls);
private _tabHostCtrl = _controls get "pylonsDynamicPylonsHostCtrl";
private _pylonControls = _tabHostCtrl getVariable QGVAR(controls);
private _presetMagazines = _control getVariable str _selectedIndex;

{
    _x params["_combo"];
    private _magazine = _presetMagazines param[_forEachIndex, ""];

    for "_index" from 0 to (lbSize _combo - 1) do {
        if (_combo lbData _index == _magazine) exitWith {
            _combo lbSetCurSel _index;
        };
    };
} forEach _pylonControls;

nil;
