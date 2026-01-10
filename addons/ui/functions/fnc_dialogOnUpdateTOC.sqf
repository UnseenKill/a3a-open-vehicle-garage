#include "..\script_component.hpp"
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
private _resupply = createHashMapFromArray(
    [A3OVG_RESUPPLY_AMMO, A3OVG_RESUPPLY_FUEL, A3OVG_RESUPPLY_REPAIR] apply {
        private _type = _x;
        [_type, keys _toc select {
            !isNil { _toc get _x get "resupply" } &&
            { _toc get _x get "resupply" get _type };
        }]
    }
);

TRACE_1(QFUNC(dialogOnUpdateTOC),_resupply);

_toc apply {
    TRACE_2(QFUNC(dialogOnUpdateTOC),_x,_y);
};

[A3OVG_EVENT_UI_TOCUPDATE, [_toc]] call CBA_fnc_localEvent;

nil;
