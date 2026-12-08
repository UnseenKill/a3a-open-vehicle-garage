#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_logistics_fnc_onMiniButtonClicked

Description:
    Click handler for logistics mini buttons

Parameters:
    0: _control - Mini button control <CONTROL>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(onMiniButtonClicked),_display);

if !assert(params[
    ["_control", nil, [controlNull]]
]) exitWith {};
if !assert(!isNull _control) exitWith {};

private _garage = _display getVariable QEGVAR(ui,garage);
private _resupplyType = _control getVariable QGVAR(resupplyType);
private _vehicle = _display getVariable QEGVAR(ui,vehicle);

if assert(_garage call["canResupply", [_resupplyType, _vehicle]]) then {
    _control ctrlEnable false;

    _garage call["resupplyVehicles", [_resupplyType, [_vehicle], {
        _thisArgs params["_control","_resupplyType"];

        // [sound,message]
        private _sounds = createHashMapFromArray[
            [A3OVG_RESUPPLY_AMMO, [QEGVAR(ui,Rearm), LSTRING(Vehicle_Rearmed_Message)]],
            [A3OVG_RESUPPLY_FUEL, [QEGVAR(ui,Refuel), LSTRING(Vehicle_Refueled_Message)]],
            [A3OVG_RESUPPLY_REPAIR, [QEGVAR(ui,Repair), LSTRING(Vehicle_Repaired_Message)]]
        ];

        _sounds get _resupplyType params["_sound","_message"];

        playSound _sound;
        [A3OVG_EVENT_UI_PUSHSTATUS, [localize _message]] call CBA_fnc_localEvent;
    }, [_control, _resupplyType]]];
};

nil;
