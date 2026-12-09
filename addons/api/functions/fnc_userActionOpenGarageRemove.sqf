#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_userActionOpenGarageRemove

Description:
    Remove user action to open garage from object

Parameters:
    0: _object - Object from which the user action will be removed <OBJECT>

Optional:
    1: _notifyServer - Whether to notify the server of the removal <BOOL>
        Set to `false` if userActionOpenGarageAdd would follow this function
        immediately for any garage object (default: true)

Example:
    (begin example)
    [building1] call A3OVG_fnc_userActionOpenGarageRemove;
    (end example)

Returns:
    <BOOLEAN> True if action was removed, false if no action was found

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(userActionOpenGarageRemove),_this);

if !assert(params[
    ["_object", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

private _notifyServer = param[1, true, [true]];

if (_notifyServer && { _object in EGVAR(core,garageObjects) }) then {
    [_object] remoteExecCall[QEFUNC(core,garageUnregisterObject), 2];
};

private _actionId = _object getVariable QGVAR(userActionOpenGarageId);

if isNil "_actionId" then {
    false;
} else {
    _object removeAction _actionId;
    _object setVariable[QGVAR(userActionOpenGarageId), nil, true];
    true;
};
