#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_registerMiniButtons

Description:
    Register rearm, refuel, and repair mini buttons

Parameters:
    0: _miniButtons - Array of mini button info <ARRAY>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(registerMiniButtons),_this);

if !assert(params[
    ["_miniButtons", nil, [[]]]
]) exitWith {};

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_REARM, 10,
    "\A3\Ui_F\data\IGUI\Cfg\Actions\reammo_ca.paa",
    LLSTRING(GarageDialog_BtnMiniRearm_Label),
    { ERROR("Implement vehicle rearm") },
    { (_this select 0) setVariable[QGVAR(resupplyType), A3OVG_RESUPPLY_AMMO] }
];

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_REPAIR, 11,
    "\A3\Ui_F\data\IGUI\Cfg\Actions\repair_ca.paa",
    LLSTRING(GarageDialog_BtnMiniRepair_Label),
    { ERROR("Implement vehicle repair") },
    { (_this select 0) setVariable[QGVAR(resupplyType), A3OVG_RESUPPLY_REPAIR] }
];

_miniButtons pushBack[
    IDC_RSCGARAGEDIALOG_BTN_MINI_REFUEL, 12,
    "\A3\Ui_F\data\IGUI\Cfg\Actions\refuel_ca.paa",
    LLSTRING(GarageDialog_BtnMiniRefuel_Label),
    { ERROR("Implement vehicle refuel") },
    { (_this select 0) setVariable[QGVAR(resupplyType), A3OVG_RESUPPLY_FUEL] }
];

nil;
