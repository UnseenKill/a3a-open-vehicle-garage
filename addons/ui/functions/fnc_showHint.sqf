#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_showHint

Description:
    Show a hint to the player via callback.

Parameters:
    0: _formatText - String to use with `format` <STRING>

Optional:
    1..x: ... - Additional parameters for `format` <ANY>

Example:
    (begin example)
    // Will format
    ["Hello, %1", "world"] call a3ovg_ui_fnc_showHint;
    // Will NOT format
    ["Single string possibly not meant for formatting"] call a3ovg_ui_fnc_showHint;
    // Localize, don't format
    ["$STR_A3OVG_UI_Hello"] call a3ovg_ui_fnc_showHint;
    // Localize, do format
    ["$STR_A3OVG_UI_Hello", 1, 2, 3] call a3ovg_ui_fnc_showHint;
    (end example)

Returns:
    Nothing

Environment:
    Client,Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(showHint),_this);

if !assert(params[
    ["_formatText", nil, [""]]
]) exitWith {};

private _message = if (count _this == 1) then {
    private _str = _formatText;

    if (_str find "$STR_" isEqualTo 0) then {
        _str = localize _str;
    };

    _str;
} else {
    private _format = +_this;

    if (_format select 0 find "$STR_" isEqualTo 0) then {
        _format set[0, localize(_format select 0)];
    };

    format _format;
};

["uiShowHint", [_message]] call EFUNC(core,runCallback);

nil;
