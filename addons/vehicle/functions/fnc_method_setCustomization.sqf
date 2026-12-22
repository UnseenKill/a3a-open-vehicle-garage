#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_setCustomization

Description:
    Set the customization of the serialized vehicle data.

    Persisting the change is left to the caller.

Parameters:
    0: _customization - Customization data <ARRAY>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(setCustomization);

if !assert(params[
    ["_customization", nil, [[]]]
]) exitWith {};

_self get "_serialized" set["custom", _customization];

nil;
