#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogOnEventGarageChanged

Description:
    Function called when the Garage data has changed. Updates the UI to reflect
    the new Garage state.

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogOnEventGarageChanged),_display);

[] call FUNC(dialogLoadUI);

nil;
