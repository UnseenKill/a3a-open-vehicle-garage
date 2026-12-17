#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_subscribeToUiEvent

Description:
    Subscribe to a UI event with a callback function

Parameters:
    0: _event - The UI event to subscribe to <STRING>
    1: _callback - The callback function to invoke when the event occurs <CODE>

Optional:
    2: _args - Optional event handler arguments <ARRAY>
        Those will be available as `_thisArgs` (see: https://cbateam.github.io/CBA_A3/docs/files/events/fnc_addEventHandlerArgs-sqf.html)

Example:
    (begin example)
    ["MyEvent", { hint "Hello, world. Event triggered." }] call a3ovg_ui_fnc_subscribeToEvent;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(subscribeToUiEvent),_this);

call EFUNC(ui,subscribeToEvent);
