#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogRegisterMiniButtons

Description:
    Register mini buttons for the Garage Dialog

Parameters:
    0: _display - The UI dialog display object <DISPLAY>

Optional:

Example:
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogRegisterMiniButtons),_this);

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _display) exitWith {};

private _miniButtons = [];
[A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS, [_miniButtons]] call CBA_fnc_localEvent;

LOG_1("%1 mini buttons registered",count _miniButtons);

private _width = UI_GRID_W;
private _xPos = 8 * UI_GRID_W;
private _controls = _display getVariable QGVAR(controls);
private _hostGrp = _controls get "hostGrpMiniButtons";
private _buttons = createHashMap;

[_miniButtons, 1, { _x }] call EFUNC(util,sortAndApply) apply {
    SUB(_xPos,_width);

    _x params["_idc","","_icon","_tooltip","_callback",["_onCreateCallback", nil, [{}]]];

    private _control = _display ctrlCreate[QGVAR(RscButtonMini), _idc, _hostGrp];

    _buttons set[_idc, _control];
    _control setVariable [QGVAR(callback), _callback];

    _control ctrlSetPositionX _xPos;
    _control ctrlSetText _icon;
    _control ctrlSetTooltip _tooltip;
    _control ctrlCommit 0;
    _control ctrlAddEventHandler["ButtonClick", {
        params["_control"];
        call(_control getVariable QGVAR(callback));
    }];

    if (!isNil "_onCreateCallback") then {
        [_control, _idc] call _onCreateCallback;
    };
};

_display setVariable[QGVAR(miniButtons), _buttons];

nil;
