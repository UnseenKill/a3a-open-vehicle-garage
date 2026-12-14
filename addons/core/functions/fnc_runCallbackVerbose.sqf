#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_runCallbackVerbose

Description:
    Executes a callback like `FUNC(runCallback)` but shows an error message if
    a callback throws an exception.

Parameters:
    0: _name - Callback name <STRING>

Optional:
    1: _params - Optional parameters <ARRAY>

Returns:
    * `nil` if all callbacks executed without throwing an exception
    * Exception message if a callback threw an exception

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(runCallbackVerbose),_this);

params["_name","_params"];

[_name, RETNIL(_params), true] call FUNC(runCallback);
