#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogTabPylonsOnMirror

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
TRACE_1(QFUNC(dialogTabPylonsOnMirror),_this);

if !assert(params[
    ["_control", nil, [controlNull]],
    ["_checked", nil, [0]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _tabHostCtrl = ctrlParentControlsGroup _control;
private _controls = _tabHostCtrl getVariable QGVAR(controls);

_controls apply {
    _x params["_combo","_mirroredIndex"];

    switch true do {
        case (0 isEqualTo _checked): {
            _combo ctrlEnable true;
        };
        case (-1 isNotEqualTo _mirroredIndex): {
            (_controls select _mirroredIndex) params["_comboMirrored"];

            _combo lbSetCurSel lbCurSel _comboMirrored;
            _combo ctrlEnable false;
        };
    };
};

nil;
