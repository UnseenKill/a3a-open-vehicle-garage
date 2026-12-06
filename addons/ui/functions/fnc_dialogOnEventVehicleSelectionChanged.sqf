#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogOnEventVehicleSelectionChanged

Description:
    CBA event handler function called when a vehicle selection changes.

Parameters:
    0: _param1 - description <TYPE>
    1: _param2 - description <TYPE>

Optional:
    2: _param3 - description <TYPE>

Example:
    (begin example)
    ["param1", "param2"] call PREFIX_fnc_name;
    (end example)

Returns:
    Return description <TYPE>

Environment:
    Client/Server/Both, Unscheduled/Scheduled, ...

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogOnEventVehicleSelectionChanged),_display);

private _vehicle = param[0, nil];

if !(isNil "_vehicle") then {
    [true] call FUNC(dialogUpdateUI);
} else {
    [false, false] call FUNC(dialogUpdateUI);
};

if (isNil { _display getVariable QGVAR(currentTabIndex) }) then {
    [A3OVG_EVENT_UI_SELECT_TAB_INDEX, [0]] call EFUNC(core,localEvent);
};

nil;
