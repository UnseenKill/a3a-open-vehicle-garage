#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_pylons_fnc_onEventMirrorToggle

Description:
    Handle mirroring of pylon loadout selections

Parameters:
    0: _control - Mirror checkbox control <CONTROL>
    1: _checked - Mirroring flag <BOOL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventMirrorToggle),_display);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_checked", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _controls = _display getVariable QEGVAR(ui,controls);
private _tabHostCtrl = _controls get "pylonsDynamicPylonsHostCtrl";
private _pylonControls = _tabHostCtrl getVariable QGVAR(controls);

_pylonControls apply {
    _x params["_combo","_mirroredIndex"];

    switch true do {
        case (0 isEqualTo _checked): {
            _combo ctrlEnable true;
        };
        case (-1 isNotEqualTo _mirroredIndex): {
            (_pylonControls select _mirroredIndex) params["_comboMirrored"];

            _combo lbSetCurSel lbCurSel _comboMirrored;
            _combo ctrlEnable false;
        };
    };
};

nil;
