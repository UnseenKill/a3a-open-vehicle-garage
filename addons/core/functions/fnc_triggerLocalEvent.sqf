#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_core_fnc_triggerLocalEvent

Description:
    Wrapper for CBA_fnc_localEvent.

Parameters:
    0: _eventName - Type of event to publish. <STRING>

Optional:
    1: _params - Parameters to pass to event handlers <ANY>

Example:
    (begin example)
    ["MyEvent1"] call a3ovg_core_fnc_triggerLocalEvent;
    ["MyEvent2", [1, 2, 3]] call a3ovg_core_fnc_triggerLocalEvent;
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
LOG("[EVENT] -----------------------------------------------------------------------");
LOG_3("%1(%2): %3 subscribers",QFUNC(triggerLocalEvent),_eventName,count(cba_events_eventNamespace getVariable[ARR_2(_eventName,[])]));
#endif

call CBA_fnc_localEvent;
