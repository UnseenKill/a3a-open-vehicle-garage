#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_triggerResultEvent

Description:
    Trigger local event until the first subscriber returns a non-nil value

Parameters:
    0: _eventName - Type of event to publish <STRING>
    1: _params - Parameters to pass to the event handlers <ANY>

Optional:

Example:
    (begin example)
    ["MyEvent1", {
        if (condition1) exitWith { "Result from handler 1" };
        nil;
    }] call CBA_fnc_addEventHandler;

    ["MyEvent1", {
        if (condition2) exitWith {};
        "Result from handler 2";
    }] call CBA_fnc_addEventHandler;

    private _result = ["MyEvent1", ["param1", "param2"]] call a3ovg_core_fnc_triggerResultEvent;
    // _result is now either "Result from handler 1", "Result from handler 2" or nil
    (end example)

Returns:
    <ANY> First subscriber non-nil value or nil.

Environment:
    Both, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(triggerResultEvent),_this);

if !assert(params[
    ["_eventName", nil, [""]]
]) exitWith {};

private["_result"];
private _params = param[1, []];

+(cba_events_eventNamespace getVariable[_eventName, []]) findIf {
    _result = _params call _x;
    !isNil "_result"
};

RETNIL(_result);
