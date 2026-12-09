#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_pp_base_fnc_classDefinition

Description:
    Return class definition hash map for position provider base class.

Parameters:

Optional:

Returns:
    <HASHMAP> Class definition

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(classDefinition),_this);

createHashMapFromArray[
    ["#type", QADDON],
    ["#flags", ["sealed"]],

    // Properties

    // Placed position
    ["_position", nil],
    // Placement request hashmap
    ["_request", nil],
    // Vector direction and up
    ["_vdup", nil],
    // Vehicle hashmap object
    ["_vehicle", nil],

    // Methods

    /**
     * getPositionAsync(Code callback) -> Nothing
     *
     * Call `callback` with vehicle position when available.
     * `callback` signature: `void callback(PositionProvider self, Vehicle vehicle, Position3D position, Vector vectorDirAndUp)`.
     */
    METHOD_ABSTRACT(getPositionAsync),

    /**
     * #create(Hashmap request, Vehicle vehicle) -> PositionProvider
     */
    METHOD_DEFINE_NAME(#create,CTOR),

    /**
     * #str() -> String
     */
    METHOD_DEFINE_BODY(#str,_self get "#type" select 0),

    /**
     * getPosition() -> Position3D
     *
     * Get calculated vehicle position.
     */
    METHOD_DEFINE_BODY(getPosition,_self get "_position"),

    /**
     * getRequest() -> Hashmap
     *
     * Get vehicle placement request hashmap.
     */
    METHOD_DEFINE_BODY(getRequest,_self get "_request"),

    /**
     * getVectorDirAndUp() -> Vector
     *
     * Get calculated vehicle direction and up vector.
     */
    METHOD_DEFINE_BODY(getVectorDirAndUp,_self get "_vdup"),

    /**
     * getVehicle() -> Vehicle
     *
     * Get vehicle hashmap object.
     */
    METHOD_DEFINE_BODY(getVehicle,_self get "_vehicle"),

    /**
     * hydrateVehicle(Object vehicle) -> Nothing
     *
     * Apply temporary customization or data to the vehicle object.
     */
    METHOD_ABSTRACT(hydrateVehicle)
];
