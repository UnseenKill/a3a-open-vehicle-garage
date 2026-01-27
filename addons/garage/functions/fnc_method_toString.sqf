#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_toString

Description:
    Convert garage object to string representation.

Parameters:

Optional:

Returns:
    <STRING> - String representation of the garage object

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
if !assert(params[
    ["_self", nil, [createHashMap]]
]) exitWith {""};

format["%1@%2", QADDON, _self get "_syncUUID"];
