#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_filterTOC

Description:
    Filters the table of contents (TOC) for player's faction and possibly
    other criteria.

Parameters:
    0: _toc - table of contents to filter <HASHMAP>

Optional:

Example:

Returns:
    <HASHMAP> New filtered table of contents

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(filterTOC),_dialog);

if !assert(params[
    ["_toc", nil, [createHashMap]]
]) exitWith {};

private _filtered = +_toc;
private _filterCallback = _dialog getVariable QGVAR(vehicleTocFilter);

_filtered apply {
    if !(_y call _filterCallback) then {
        _filtered deleteAt _x;
    };
};

_filtered;
