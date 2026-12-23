#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_purgePrefix

Description:
    Delete saved data with a specific prefix from the garage storage.

Parameters:

Optional:
    0: _prefix - The prefix of the data to be deleted <STRING>

Example:
    (begin example)
    // Delete all data with no prefix
    [] call a3ovg_fnc_purgePrefix;

    // If prefixes are enabled (set), delete all data with the prefix "prefix"
    ["prefix"] call a3ovg_fnc_purgePrefix;
    (end example)

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(purgePrefix));
A3OVG_VERIFY_SERVER();

private _prefix = param[0, nil, [""]];

LOG_1("Purging garage data with prefix: %1.",RETDEF(_prefix,"N/A"));

if !assert(!isNil QEGVAR(garage,garage)) exitWith {
    ERROR("Garage system not initialized");
};

EGVAR(garage,garage) call["purge", [RETNIL(_prefix)]];

nil;
