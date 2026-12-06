params [
    ["_vehicle", nil, [objNull]],
    ["_collider", nil, [objNull]],
    ["_enable", false, [false]]
];

_vehicle setPhysicsCollisionFlag _enable;
if (!isNil "_collider") then {
    _collider setPhysicsCollisionFlag _enable;
    if (_enable) then {
        [_vehicle, _collider] remoteExec ["enableCollisionWith", _vehicle];
    } else {
        [_vehicle, _collider] remoteExec ["disableCollisionWith", _vehicle];
    };
};

nil;
