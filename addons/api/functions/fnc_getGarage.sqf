#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_api_fnc_getGarage

Description:
    Get garage interface singleton object.

Parameters:

Optional:

Example:
    (begin example)
    private _garage = [] call A3OVG_fnc_getGarage;
    (end example)

Returns:
    <HASHMAP-OBJECT>

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(getGarage));

if (isNil QEGVAR(garage,garage)) exitWith {
    ERROR_1("%1() called before garage initialization.",QFUNCMAIN(getGarage));
};

EGVAR(garage,garage);
