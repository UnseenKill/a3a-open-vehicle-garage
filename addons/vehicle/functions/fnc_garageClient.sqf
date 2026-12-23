#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_garageClient

Description:
    Put vehicle into garage.

Parameters:
    0: _vehicle - Vehicle to put into garage <OBJECT>
    1: _player - Player garaging the vehicle <OBJECT>

Optional:

Example:
    (begin example)
    [vehicle1] call a3ovg_vehicle_fnc_garageClient;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(garageClient));
A3OVG_VERIFY_CLIENT();

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_player", nil, [objNull]]
]) exitWith {};

if !assert(!isNull _vehicle) exitWith {};

// The "player" here is _meant_ to be the calling player, not the one from the
// parameter which _might_ be null.
private _result = ["canVehicleGarage", [_vehicle, player]] call EFUNC(core,runCallbackVerbose);
if (!isNil "_result") exitWith {
    LOG_3("%1(): garaging of ""%2"" declined by callback: %3",QFUNC(garageClient),_vehicle,_result);
};

private _attached = attachedObjects _vehicle select {
    !isNil { ["canIgnoreAttached", [_x]] call EFUNC(core,runCallback) };
};

private _index = _attached findIf {
    !isNil { ["canVehicleGarage", [_x, _player, _vehicle]] call EFUNC(core,runCallbackVerbose) };
};

if (_index != -1) exitWith {
    LOG_4("%1(): vehicle garaging of %2 denied by attached object %3 for %4",QFUNC(garageClient),_vehicle,_attached select _index,_player);
    [format[LELSTRING(UI,VehicleGarageDeniedAttached), A3OVG_VEH_NAME(_attached select _index)]] call EFUNC(ui,showHint);
};

[_attached + [_vehicle], _player] remoteExecCall[QFUNC(garageServer), 2];

nil;
