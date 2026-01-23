#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogButtonResupplyOnClicked

Description:
    Handler for resupply (refuel/rearm/repair) button clicks in the Garage Dialog.

Parameters:
    0: _control - The button control that was clicked <CONTROL>

Optional:

Returns:
    Nothing

Environment:
    Client, Scheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogButtonResupplyOnClicked),_display);
A3OVG_MAKE_SCHEDULED(FUNC(dialogButtonResupplyOnClicked));

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _garage = _display getVariable QGVAR(garage);
private _resupplyType = _control getVariable QGVAR(resupplyType);
private _vehicle = _display getVariable QGVAR(vehicle);

if (_garage call["canResupply", [_resupplyType, _vehicle]]) then {
    _control ctrlEnable false;

    _garage call["resupplyVehicles", [_resupplyType, [_vehicle], {
        _thisArgs params["_control","_resupplyType"];

        private _sounds = createHashMapFromArray[
            [A3OVG_RESUPPLY_AMMO, QGVAR(Rearm)],
            [A3OVG_RESUPPLY_FUEL, QGVAR(Refuel)],
            [A3OVG_RESUPPLY_REPAIR, QGVAR(Repair)]
        ];

        playSound (_sounds get _resupplyType);
    }, [_control, _resupplyType]]];
};

nil;
