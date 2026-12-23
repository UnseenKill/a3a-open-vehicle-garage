#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_visual_fnc_playerPlaceVehicle

Description:
    Allow player to visually place a vehicle of specified class.

Parameters:
    0: _vehicleClass - Vehicle class name <STRING>
    1: _parameters - Vehicle placement parameters <HASHMAP>
        - "_callbackAbort" : Callback when aborting placement <CODE> [void code(String vehicleClass)]
        - "_callbackStart" : Callback when vehicle object created <CODE> [void code(Object vehicle)]
        - "_callbackPlaced" : Callback when placement is completed <CODE> [void code(Object vehicle, Array position, Array vectorDirAndUp)]

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(playerPlaceVehicle));
A3OVG_MAKE_SCHEDULED(FUNC(playerPlaceVehicle));
A3OVG_GET_CONFIG(_config);

if !assert(params[
    ["_vehicleClassOrObj", nil, ["", objNull]],
    ["_parameters", nil, [createHashMap]]
]) exitWith {};

if !assert(!(_vehicleClassOrObj isEqualType objNull) || { !isNull _vehicleClassOrObj }) exitWith {};
if !assert(!(_vehicleClassOrObj isEqualType "") || { _vehicleClassOrObj isNotEqualTo "" }) exitWith {};
if !assert([_parameters, [
    ["callbackAbort", {}, [{}, []]],
    ["callbackCheck", {}, [{}, []]],
    ["callbackStart", {}, [{}, []]],
    ["callbackPlaced", nil, [{}, []]]
]] call EFUNC(util,validateHashMap)) exitWith {};

// Normalize callbacks to [{}, []] format
_parameters apply {
    if (_x find "callback" isEqualTo 0) then {
        if (_y isEqualType {}) then {
            _parameters set[_x, [_y, []]];
        };
    };
};

private _canDelete = (_vehicleClassOrObj isEqualType "");
private _extract = if (_vehicleClassOrObj isEqualType objNull) then {
    [_vehicleClassOrObj, typeOf _vehicleClassOrObj];
} else {
    [_vehicleClassOrObj createVehicleLocal[0,0,1000], _vehicleClassOrObj];
};

if !assert(_extract params[
    ["_vehicle", nil, [objNull]],
    ["_vehicleClass", nil, [""]]
]) exitWith {};

_vehicle setVariable[QEGVAR(core,isPlacing), true];
_vehicle setVariable["BIS_enableRandomization", false];

[_vehicle] call FUNCMAIN(userActionVehicleGarageRemove);

if assert(_parameters get "callbackStart" params[["_callbackCode", nil, [{}]], ["_callbackParams", nil, [[]]]]) then {
    [_vehicle, _callbackParams] call _callbackCode;
};

_vehicle enableSimulation false;
_vehicle allowDamage false;
_vehicle lockInventory true;
_vehicle lock true;
_vehicle setPhysicsCollisionFlag false;
_vehicle setPosATL[0,0,1000];
_vehicle setVectorUp[0,0,1];
_vehicle setDir 0;
_vehicle setVariable[QGVAR(bbRelative), 0 boundingBoxReal _vehicle];

uiSleep 0.1;

private _display = findDisplay 46;
private _events = [];

GVAR(collisions) = [];
GVAR(dynamicText) = scriptNull;
GVAR(placementAbort) = false;
GVAR(placeVehicle) = _vehicle;
GVAR(paintBBs) = [_vehicle];
GVAR(placementRadius) = [_config >> "PositionProvider" >> "Visual" >> "placementRadius", "NUMBER", 20] call CBA_fnc_getConfigEntry;
GVAR(rotateCW) = false;
GVAR(rotateCCW) = false;
GVAR(validatePlacementCallback) = nil;
GVAR(wantWater) = _vehicle isKindOf "Ship";

if assert(_parameters get "callbackCheck" params[["_checkCode", nil, [{}]], ["_checkParams", nil, [[]]]]) then {
    if (_checkCode isNotEqualTo {}) then {
        GVAR(validatePlacementCallback) = [_checkCode, _checkParams];
    };
};

GVAR(ignoreKeys) = flatten[["Action", "leanLeft", "leanRight", "ingamePause"] apply {
    actionKeys _x;
}];

// Disable collision for anything within the placement radius
GVAR(nearestObjects) = nearestObjects[player, ["LandVehicle","Air","CAManBase","House","ThingX"], GVAR(placementRadius) * 2] - [_vehicle];
GVAR(nearestObjects) apply {
    _x setVariable[QGVAR(collisionDisabled), true];
    [_vehicle, _x, false] call EFUNC(util,enableCollision);

    LOG_1("pre-disabled collision with object %1",_x);
};

_events pushBack["KeyDown", _display displayAddEventHandler["KeyDown", {
    params["_display", "_key", "_shift", "_ctrl", "_alt"];

    _key = [_key, _shift, _ctrl, _alt] call EFUNC(util,adjustDIK);

    // Escape doesn't get handed down to KeyUp event, so we handle it here
    switch true do {
        case(_key arrayIntersect actionKeys "ingamePause" isNotEqualTo []): {
            GVAR(placeVehicle) = nil;
            GVAR(placementAbort) = true;
            true;
        };

        case(_key arrayIntersect actionKeys "leanLeft" isNotEqualTo []): { GVAR(rotateCW) = true; true };
        case(_key arrayIntersect actionKeys "leanRight" isNotEqualTo []): { GVAR(rotateCCW) = true; true };

        default {
            _key arrayIntersect GVAR(ignoreKeys) isNotEqualTo [];
        };
    };
}]];

_events pushBack["KeyUp", _display displayAddEventHandler["KeyUp", {
    params["_display", "_key", "_shift", "_ctrl", "_alt"];

    _key = [_key, _shift, _ctrl, _alt] call EFUNC(util,adjustDIK);

    switch true do {
        case(_key arrayIntersect actionKeys "leanLeft" isNotEqualTo []): { GVAR(rotateCW) = false };
        case(_key arrayIntersect actionKeys "leanRight" isNotEqualTo []): { GVAR(rotateCCW) = false };

        case(_key arrayIntersect actionKeys "Action" isNotEqualTo []): {
            if GVAR(validPlacement) then {
                GVAR(placeVehicle) = nil;
            };
        };
    };

    nil;
}]];

GVAR(eachFrameEH_Preview) = addMissionEventHandler["EachFrame", {
    if isNil(QGVAR(placeVehicle)) exitWith {
        GVAR(collisions) apply {
            [_x, []] call EFUNC(util,setObjectColor);
            [_x, objNull, true] call EFUNC(util,enableCollision);
        };
    };

    GVAR(position) = screenToWorld[0.5, 0.5];

    private _vehicle = GVAR(placeVehicle);
    private _wantUpdate = GVAR(rotateCW) || GVAR(rotateCCW) || (!isNil QGVAR(validatePlacementCallback));

    if (!_wantUpdate && { GVAR(position) distance getPosATL _vehicle < 0.25 }) exitWith {};

    if (GVAR(position) distance2D player > GVAR(placementRadius)) then {
        private _vector = vectorNormalized(GVAR(position) vectorDiff getPosATL player);
        GVAR(position) = getPosATL player vectorAdd(_vector vectorMultiply(GVAR(placementRadius) + 0.5));
    };

    if (GVAR(rotateCW)) then {
        _vehicle setDir((getDir _vehicle - diag_deltaTime * 120) mod 360);
    } else {
        if (GVAR(rotateCCW)) then {
            _vehicle setDir((getDir _vehicle + diag_deltaTime * 120) mod 360);
        };
    };

    GVAR(collisions) apply {
        [_x, []] call EFUNC(util,setObjectColor);
    };
    GVAR(paintBBs) = GVAR(paintBBs) - GVAR(collisions);
    GVAR(collisions) = [];

    GVAR(validPlacement) = GVAR(wantWater) isEqualTo surfaceIsWater GVAR(position);
    GVAR(validPlacement) = GVAR(validPlacement) && { player distance GVAR(position) < GVAR(placementRadius) };

    if GVAR(validPlacement) then {
        private _bbRelative = _vehicle getVariable QGVAR(bbRelative);
        private _radius = _bbRelative select 2;
        private _vicinity = nearestObjects[GVAR(position), ["LandVehicle","Air","CAManBase","House","ThingX"], _radius * 2] - [_vehicle];
        private _marker = GVAR(marker);

        _marker setMarkerColorLocal "ColorBrown";
        _marker setMarkerShapeLocal "RECTANGLE";
        _marker setMarkerBrushLocal "FDiagonal";

        private _index = _vicinity findIf {
            private _boundingBox = 0 boundingBoxReal _x;
            _boundingBox set[0, _x modelToWorld(_boundingBox select 0)];
            _boundingBox set[1, _x modelToWorld(_boundingBox select 1)];

            private _markerCenter = ((_boundingBox select 0) vectorAdd(_boundingBox select 1)) vectorMultiply 0.5;
            private _markerDimensions = (_boundingBox select 1) vectorAdd((_boundingBox select 0) vectorMultiply -1) vectorMultiply 0.5;

            _marker setMarkerDirLocal getDir _x;
            _marker setMarkerPosLocal _markerCenter;
            _marker setMarkerSizeLocal(_markerDimensions vectorMultiply 1.5 select[0,2]);
            _x inArea _marker;
        };

        // Only shoot rays if we found a potential collision
        if (_index > -1) then {
            private _collider = _vicinity select _index;
            private _boxMin = AGLToASL(_vehicle modelToWorld(_bbRelative select 0));
            private _boxMax = AGLToASL(_vehicle modelToWorld(_bbRelative select 1));
            private _rays = [];

            // Cross (minX,minY,minZ) -> (maxX,maxY,minZ)
            _rays pushBack[[_boxMin select 0, _boxMin select 1, _boxMin select 2], [_boxMax select 0, _boxMin select 1, _boxMin select 2]];
            // Diagonal left side face bottom to top (minX,minY,minZ) -> (minX,maxY,maxZ)
            _rays pushBack[[_boxMin select 0, _boxMin select 1, _boxMin select 2], [_boxMin select 0, _boxMax select 1, _boxMax select 2]];
            // Diagonal left side face top to bottom (minX,minY,maxZ) -> (minX,maxY,minZ)
            _rays pushBack[[_boxMin select 0, _boxMin select 1, _boxMax select 2], [_boxMin select 0, _boxMax select 1, _boxMin select 2]];
            // Diagonal right side face bottom to top (maxX,minY,minZ) -> (maxX,maxY,maxZ)
            _rays pushBack[[_boxMax select 0, _boxMin select 1, _boxMin select 2], [_boxMax select 0, _boxMax select 1, _boxMax select 2]];
            // Diagonal right side face top to bottom (maxX,minY,maxZ) -> (maxX,maxY,minZ)
            _rays pushBack[[_boxMax select 0, _boxMin select 1, _boxMax select 2], [_boxMax select 0, _boxMax select 1, _boxMin select 2]];
            // Diagonal front face bottom to top (minX,minY,minZ) -> (maxX,minY,maxZ)
            _rays pushBack[[_boxMin select 0, _boxMin select 1, _boxMin select 2], [_boxMax select 0, _boxMin select 1, _boxMax select 2]];
            // Diagonal front face top to bottom (minX,minY,maxZ) -> (maxX,minY,minZ)
            _rays pushBack[[_boxMin select 0, _boxMin select 1, _boxMax select 2], [_boxMax select 0, _boxMin select 1, _boxMin select 2]];
            // Diagonal back face bottom to top (minX,maxY,minZ) -> (maxX,maxY,maxZ)
            _rays pushBack[[_boxMin select 0, _boxMax select 1, _boxMin select 2], [_boxMax select 0, _boxMax select 1, _boxMax select 2]];
            // Diagonal back face top to bottom (minX,maxY,maxZ) -> (maxX,maxY,minZ)
            _rays pushBack[[_boxMin select 0, _boxMax select 1, _boxMax select 2], [_boxMax select 0, _boxMax select 1, _boxMin select 2]];

            GVAR(validPlacement) = _rays findIf {
                lineIntersects[_x # 0, _x # 1, _vehicle];
            } == -1;

            if (!GVAR(validPlacement) && { !(_collider in GVAR(collisions)) }) then {
                LOG_1("Collision with %1",_collider);

                _collider setVariable[QGVAR(bbRelative), 0 boundingBoxReal _collider];
                _collider setVariable[QGVAR(collisionDisabled), true];

                GVAR(collisions) pushBack _collider;
                GVAR(paintBBs) pushBackUnique _collider;
                [_collider, [1,0.3,0.1,0.5]] call EFUNC(util,setObjectColor);
                [_vehicle, _collider, false] call EFUNC(util,enableCollision);
                GVAR(nearestObjects) pushBackUnique _collider;
            };
        };
    };

    // Check optional placement validation callback
    if (GVAR(validPlacement) && { !isNil QGVAR(validatePlacementCallback) }) then {
        try {
            GVAR(validatePlacementCallback) params["_callback","_args"];
            [_vehicle, GVAR(position), _args] call _callback;
        } catch {
            GVAR(validPlacement) = false;

            if (_exception isEqualType "" && { scriptDone GVAR(dynamicText) }) then {
                GVAR(dynamicText) = [_exception, 0, 0.98, 5, 0] spawn BIS_fnc_dynamicText;
            };
        };
    };

    // If ship (wantWater) then position on water surface
    if GVAR(wantWater) then {
        _vehicle setPosASLW[GVAR(position)#0, GVAR(position)#1, 0];
        _vehicle setVectorUp[0,0,1];
    } else {
        _vehicle setPosATL[GVAR(position)#0, GVAR(position)#1, 0.05];
        _vehicle setVectorUp surfaceNormal getPosASL _vehicle;
    };

    // keep vehicle PhysX sleeping while we're still in placement ui;
    // should be automatically "awakened" by the engine when we enable simulation (or after some time)
    _vehicle awake false;

    _vehicle setVariable[QGVAR(dir), getDir _vehicle];
    _vehicle setVariable[QGVAR(pos), getPosATL _vehicle];
    _vehicle setVariable[QGVAR(vdup), [vectorDir _vehicle, vectorUp _vehicle]];

    if (GVAR(validPlacement) isNotEqualTo(GVAR(placeVehicle) getVariable[QGVAR(isValidPosition), true])) then {
        GVAR(placeVehicle) setVariable[QGVAR(isValidPosition), GVAR(validPlacement)];

        if !GVAR(validPlacement) then {
            [GVAR(placeVehicle), [1,0.3,0.1,0.5]] call EFUNC(util,setObjectColor);
            [_vehicle, objNull, false] call EFUNC(util,enableCollision);
        } else {
            [GVAR(placeVehicle), []] call EFUNC(util,setObjectColor);
            [_vehicle, objNull, true] call EFUNC(util,enableCollision);
        };
    };
}];

#ifndef __A3OVG_PRODUCTION__
GVAR(eachFrameEH_Debug) = addMissionEventHandler["EachFrame", {
    if isNil(QGVAR(placeVehicle)) exitWith {};

    GVAR(paintBBs) apply {
        //       7(0,0;1,1;1,2)      +------------------+    6(1,0;1,1;1,2)
        //                          /|H                /|G
        //                         / |                / |
        //                        /  |               /  |
        //       4(0,0;0,1;1,2)  +------------------+   |    5(1,0;0,1;1,2)
        //                       |E  |            F |   |
        //                       |   |              |   |
        //       3(0,0;1,1;02)   |   +--------------|---+    2(1,0;1,1;0,2)
        //                       |  /D              |  /C
        //                       | /                | /
        //                       |/                 |/
        //                       +------------------+
        //       0(0,0;0,1;0,2)  A                  B        1(1,0;0,1;0,2)

        private _vehicle = _x;
        private _boundingBox = _vehicle getVariable QGVAR(bbRelative);
        private _lines = [];
        private _bounds = [];

        _bounds pushBack[_boundingBox select 0 select 0, _boundingBox select 0 select 1, _boundingBox select 0 select 2]; // Min X,Y
        _bounds pushBack[_boundingBox select 1 select 0, _boundingBox select 0 select 1, _boundingBox select 0 select 2]; // Max X, Min Y
        _bounds pushBack[_boundingBox select 1 select 0, _boundingBox select 1 select 1, _boundingBox select 0 select 2]; // Max X,Y
        _bounds pushBack[_boundingBox select 0 select 0, _boundingBox select 1 select 1, _boundingBox select 0 select 2]; // Min X, Max Y

        _bounds pushBack[_boundingBox select 0 select 0, _boundingBox select 0 select 1, _boundingBox select 1 select 2]; // Min X,Y
        _bounds pushBack[_boundingBox select 1 select 0, _boundingBox select 0 select 1, _boundingBox select 1 select 2]; // Max X, Min Y
        _bounds pushBack[_boundingBox select 1 select 0, _boundingBox select 1 select 1, _boundingBox select 1 select 2]; // Max X,Y
        _bounds pushBack[_boundingBox select 0 select 0, _boundingBox select 1 select 1, _boundingBox select 1 select 2]; // Min X, Max Y

        _bounds = _bounds apply { _vehicle modelToWorld _x };

        // Bottom square
        _lines pushBack[_bounds select 0, _bounds select 1, [1,0,0,1]]; // A-B
        _lines pushBack[_bounds select 1, _bounds select 2, [1,0,0,1]]; // B-C
        _lines pushBack[_bounds select 2, _bounds select 3, [1,0,0,1]]; // C-D
        _lines pushBack[_bounds select 3, _bounds select 0, [1,0,0,1]]; // D-A

        // Top square
        _lines pushBack[_bounds select 4, _bounds select 5, [1,1,0,1]]; // A-B
        _lines pushBack[_bounds select 5, _bounds select 6, [1,1,0,1]]; // B-C
        _lines pushBack[_bounds select 6, _bounds select 7, [1,1,0,1]]; // C-D
        _lines pushBack[_bounds select 7, _bounds select 4, [1,1,0,1]]; // D-A

        // Vertical lines
        _lines pushBack[_bounds select 0, _bounds select 4, [0,0,1,1]]; // A-E
        _lines pushBack[_bounds select 1, _bounds select 5, [0,0,1,1]]; // B-F
        _lines pushBack[_bounds select 2, _bounds select 6, [0,0,1,1]]; // C-G
        _lines pushBack[_bounds select 3, _bounds select 7, [0,0,1,1]]; // D-H

        _lines apply {
            drawLine3D[_x select 0, _x select 1, _x select 2, 40];
        };
    };
}];
#endif

GVAR(marker) = createMarkerLocal[hashValue _vehicle, [0,0,0]];
#ifndef __A3OVG_PRODUCTION__
GVAR(marker) setMarkerAlphaLocal 0;
#endif

player setVariable[QEGVAR(core,isPlacing), true];

LOG_1("%1: placement loop starting",QFUNC(playerPlaceVehicle));
waitUntil { (isNil QGVAR(placeVehicle)) || { isNull GVAR(placeVehicle) } };
LOG_1("%1: placement loop ended",QFUNC(playerPlaceVehicle));

player setVariable[QEGVAR(core,isPlacing), nil];

GVAR(placeVehicle) = nil;
deleteMarker GVAR(marker);

// Re-enable collisions
GVAR(nearestObjects) apply {
    _x setVariable[QGVAR(collisionDisabled), nil];

    [_x, objNull, true] call EFUNC(util,enableCollision);
    [_vehicle, _x, true] call EFUNC(util,enableCollision);

    LOG_1("re-enabled collision with object %1",_x);
};

GVAR(validPlacement) = GVAR(validPlacement) && { !GVAR(placementAbort) };

removeMissionEventHandler["EachFrame", GVAR(eachFrameEH_Preview)];
removeMissionEventHandler["EachFrame", GVAR(eachFrameEH_Debug)];
_events apply { _display displayRemoveEventHandler _x };

private _vectorDirAndUp = [vectorDir _vehicle, vectorUp _vehicle];

if (_canDelete || { !GVAR(validPlacement) }) then {
    attachedObjects _vehicle apply { deleteVehicle _x };
    deleteVehicle _vehicle;
    _vehicle = objNull;
};

// Clean up internal GVARs, reset things we forced upon the vehicle before
if !(isNull _vehicle) then {
    _vehicle setVariable[QEGVAR(core,isPlacing), false];
    _vehicle setVariable[QGVAR(bbRelative), nil];
    _vehicle setVariable[QGVAR(dir), nil];
    _vehicle setVariable[QGVAR(pos), nil];
    _vehicle setVariable[QGVAR(vdup), nil];

    _vehicle enableSimulation true;
    _vehicle allowDamage true;
    _vehicle lockInventory false;
    _vehicle lock false;
    _vehicle setPhysicsCollisionFlag true;
};

if !GVAR(validPlacement) then {
    LOG_1("%1: placement aborted",QFUNC(playerPlaceVehicle));

    if assert(_parameters get "callbackAbort" params[["_callbackCode", nil, [{}]], ["_callbackParams", nil, [[]]]]) then {
        [_vehicleClass, _callbackParams] call _callbackCode;
    };
} else {
    LOG_1("%1: placement confirmed",QFUNC(playerPlaceVehicle));

    if assert(_parameters get "callbackPlaced" params[["_callbackCode", nil, [{}]], ["_callbackParams", nil, [[]]]]) then {
        [_vehicle, GVAR(position), _vectorDirAndUp, _callbackParams] call _callbackCode;
    };
};

nil;
