#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_core_fnc_globalEvent

Description:
    Wrapper for CBA_fnc_globalEvent.

Parameters:
    0: _eventName - Type of event to publish. <STRING>

Optional:
    1: _params - Parameters to pass to event handlers <ANY>

Example:
    (begin example)
    ["MyEvent1"] call A3OVG_core_fnc_globalEvent;
    ["MyEvent2", [1, 2, 3]] call A3OVG_core_fnc_globalEvent;
    (end example)

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
#ifndef __A3OVG_PRODUCTION__
params [["_eventName", "", [""]]];
"[EVENT] -----------------------------------------------------------------------" call CBA_fnc_log;
LOG_3("%1(%2): %3 subscribers",QFUNC(globalEvent),_eventName,count(cba_events_eventNamespace getVariable[ARR_2(_eventName,[])]));
#endif

call CBA_fnc_globalEvent;
