#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_garage_fnc_method_getVehicleTOC

Description:
    Retrieve the Table of Contents (TOC) of vehicles stored in the garage.

Parameters:

Optional:

Returns:
    <HASHMAP> - Vehicle TOC

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(getVehicleTOC);

_self get "_toc";
