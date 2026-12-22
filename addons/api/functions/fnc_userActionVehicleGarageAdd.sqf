#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_userActionOpenGarageAdd

Description:
    Adds the "Garage vehicle" user action to a vehicle

Parameters:
    0: _vehicle - Vehicle object <OBJECT>

Optional:
    1: _priority - Priority of the action <NUMBER> (default: 6)
    2: _range - Range of the action <NUMBER> (default: 10 from config)
    3: _actionRadius - Radius around a garage in the vehicle can be garaged <NUMBER> (default: 50 from config)

Example:
    (begin example)
    [vehicle1] call a3ovg_fnc_userActionVehicleGarageAdd;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled, PostInit phase

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNCMAIN(userActionVehicleGarageAdd));

if !assert(params[
    ["_vehicle", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

A3OVG_GET_CONFIG(_config);

private _priority = param[1, 6, [0]];
private _range = param[2, getNumber(_config >> "Features" >> "vehicleUserActionRange"), [0]];
private _actionRadius = param[3, getNumber(_config >> "Features" >> "vehicleUserActionRadius"), [0]];

if (_vehicle getVariable[QEGVAR(core,isPlacing), false]) exitWith {
    LOG_1("%1(): vehicle is currently being placed; not adding garage action",QFUNCMAIN(userActionVehicleGarageAdd));
};

[_vehicle] call FUNCMAIN(userActionVehicleGarageRemove);

private _actionId = _vehicle addAction[
    "",
    QUOTE(call FUNCMAIN(garageVehicle)),
    nil,
    _priority,
    false,
    true,
    "",
    QUOTE([ARR_2(_originalTarget,_this)] call EFUNC(core,userActionGarageCanShow)),
    _range
];
_vehicle setUserActionText[
    _actionId,
    "<img size='1' image='\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa' /> " + format[LELSTRING(UI,vehicleGarageUALong), getText(configOf _vehicle >> "displayName")],
    "<img size='1' image='\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa' /> " + LELSTRING(UI,vehicleGarageUA)
];
_vehicle setVariable[QEGVAR(core,userActionGarageVehicleId), _actionId];
_vehicle setVariable[QEGVAR(core,userActionGarageVehicleRadius), _actionRadius];

nil;
