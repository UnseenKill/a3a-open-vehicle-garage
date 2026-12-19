#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_zen_fnc_onDialogLoad

Description:
    Set up UI handlers for customization tab

Parameters:
    0: _dialog - Garage dialog <DISPLAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onDialogLoad),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};

[IDC_RSCGARAGEDIALOG_BUTTON_CUSTOMIZE_IN_ZEN_GARAGE, "ButtonClick", A3OVG_EVENT_UI_CUSTOMIZE_ZEN_OPEN_GARAGE] call EFUNC(ui,ctrlTieEventToEvent);
[A3OVG_EVENT_UI_CUSTOMIZE_ZEN_OPEN_GARAGE, LINKFUNC(prepareVehicle)] call EFUNC(ui,subscribeToEvent);

nil;
