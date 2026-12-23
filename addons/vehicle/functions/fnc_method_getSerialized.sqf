#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_method_getSerialized

Description:
    Get a deep copy of the serialized vehicle data.

    Changes to the returned data do not persist; use the dedicated setters.

Parameters:

Optional:

Returns:
    <HASHMAP> - Deep copy of the serialized vehicle data

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getSerialized);

+(_self get "_serialized");
