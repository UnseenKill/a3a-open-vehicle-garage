#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_runCallback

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
    ["uiShowHint", ["Hello world (%1)!", 1337]] call a3ovg_fnc_runCallback;
    private _canOpen = ["canGarageOpen", [player]] call a3ovg_fnc_runCallback;
    (end example)

Returns:
    * `nil` if all callbacks executed without throwing an exception
    * Exception message if a callback threw an exception

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(runCallback),_this);

call EFUNC(core,runCallback);
