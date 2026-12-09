#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onEventVehicleSelectedPlacement

Description:
    Handle the event when a vehicle is selected for placement.

Parameters:
    0: _vehicle - Vehicle selected for placement <HASHMAP>
    1: _request - Request data for vehicle placement provider <HASHMAP>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onEventVehicleSelectedPlacement),_dialog);

if !assert(params[
    ["_vehicle", nil, [createHashMap]],
    ["_request", nil, [createHashMap]]
]) exitWith {};

_request set["customization", _dialog getVariable QGVAR(customization)];

nil;
