#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_runCallback

Description:
    Run callback code from config

Parameters:
    0: _name - Callback name <STRING>

Optional:
    1: _params - Optional parameters <ARRAY>
    2: _canShowError - if a callback fails, whether to show immediately 
        (default: false) <BOOL>

Example:
    (begin example)
    ["uiShowHint", ["Hello world (%1)!", 1337]] call a3ovg_core_fnc_runCallback;
    private _canOpen = ["canGarageOpen", [player]] call a3ovg_core_fnc_runCallback;
    (end example)

Returns:
    * `nil` if all callbacks executed without throwing an exception
    * Exception message if a callback threw an exception

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
// Avoid RPT spam and don't log "can*" callbacks
#ifdef DEBUG_MODE_FULL
if (_this isNotEqualTo [] && {_this select 0 isEqualType "" && {toLowerANSI(_this select 0) find "can" != 0}}) then {
    TRACE_1(QFUNC(runCallback),_this);
};
#endif

if !assert(params[
    ["_name", nil, [""]]
]) exitWith {};

if (isNil QGVAR(callbacks)) exitWith {
    ERROR_1("callbacks not yet compiled; cannot run callback %1",_name);
};

private _params = param[1, [], [[]]];
private _canShowError = param[2, false, [true]];

private _key = toLowerANSI _name;
private _callbacks = GVAR(callbacks) get _key;

if !assert(!isNil "_callbacks") exitWith {
    ERROR_1("no such compiled callback: %1",_key);
};

private _result = nil;

try {
    _callbacks findIf { 
        _result = _params call _x;
        !isNil "_result";
    };
} catch {
    LOG_2("Callback ""%1"" result: %2",_name,_exception);

    if (_canShowError && hasInterface && (_exception isEqualType "")) then {
        ["%1", _exception] call EFUNC(ui,showHint);
    };

    _result = _exception;
};

RETNIL(_result);
