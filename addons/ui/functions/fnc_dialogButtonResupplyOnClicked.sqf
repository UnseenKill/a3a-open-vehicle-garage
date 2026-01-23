#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogButtonResupplyOnClicked

Description:
    Handler for resupply (refuel/rearm/repair) button clicks in the Garage Dialog.

Parameters:
    0: _control - The button control that was clicked <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogButtonResupplyOnClicked),_display);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _resupplyType = _control getVariable QGVAR(resupplyType);

TRACE_1(QFUNC(dialogButtonResupplyOnClicked),RETNIL(_resupplyType));

nil;
