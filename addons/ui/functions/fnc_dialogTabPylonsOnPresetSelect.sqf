#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTabPylonsOnPresetSelect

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
TRACE_1(QFUNC(dialogTabPylonsOnPresetSelect),_this);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_selectedIndex", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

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

nil;
