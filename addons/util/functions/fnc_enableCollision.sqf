#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_util_fnc_enableCollision

Description:
    Enables or disables collision between two objects on the client where _vehicle is local.

Parameters:
    0: _vehicle - Vehicle object <OBJECT>
    1: _collider - Collider object <OBJECT>
    2: _enable - Enable collision <BOOL>

Optional:

Example:
    (begin example)
    [_vehicle, _collider, true] call A3OVG_util_fnc_enableCollision;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    Creep'nCrunch / jwoodruff40
---------------------------------------------------------------------------- */
if !assert(params [
    ["_vehicle", nil, [objNull]],
    ["_collider", nil, [objNull]],
    ["_enable", false, [false]]
]) exitWith {};

_vehicle setPhysicsCollisionFlag _enable;

if (isNil "_collider") exitWith {};

_collider setPhysicsCollisionFlag _enable;
if (_enable) then {
    [_vehicle, _collider] remoteExec ["enableCollisionWith", _vehicle];
} else {
    [_vehicle, _collider] remoteExec ["disableCollisionWith", _vehicle];
};

nil;
