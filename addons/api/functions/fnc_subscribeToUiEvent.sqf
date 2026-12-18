#include "..\script_component.hpp"
#include "\z\a3ovg\addons\ui\ui_define.hpp"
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
    <NUMBER> - CBA event id

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(subscribeToUiEvent),_this);

if !assert(!isNull(uiNamespace getVariable[QEGVAR(ui,dialog), displayNull])) exitWith {
    ERROR_1("%1(): cannot subscribe to UI event; garage dialog not found",QFUNCMAIN(subscribeToUiEvent));
};

call EFUNC(ui,subscribeToEvent);
