#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogOnUpdateTOC

Description:
    Populate vehicle list after TOC update

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogOnUpdateTOC),_display);

private _toc = _display getVariable QGVAR(toc);

// TODO: implement in "ui_resupply" addon
//[] call FUNC(dialogUpdateResupplyGauges);

[A3OVG_EVENT_UI_TOCUPDATE, [_toc]] call EFUNC(core,localEvent);

nil;
