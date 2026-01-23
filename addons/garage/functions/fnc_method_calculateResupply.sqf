#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_garage_fnc_method_calculateResupply

Description:
    Calculate resupply status

Parameters:

Optional:

Returns:
    Nothing

Environment:
    Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
METHOD_PREAMBLE(calculateResupply);
A3OVG_VERIFY_SERVER();

private _toc = _self get "_toc";
private _resupply = createHashMapFromArray(
    [A3OVG_RESUPPLY_AMMO, A3OVG_RESUPPLY_FUEL, A3OVG_RESUPPLY_REPAIR] apply {
        private _type = _x;
        [_type, keys _toc select {
            !isNil { _toc get _x get "resupply" } &&
            { _toc get _x get "resupply" get _type };
        }]
    }
);

private _vehicles = createHashMapFromArray(flatten values _resupply apply {
    [_x, [_x] call EFUNC(vehicle,load)];
});

_resupply apply {
    private _type = _x;
    private _uuids = _y;

    private _totalCurrent = 0;
    private _totalMax = 0;
    private _isVanilla = true;

    _resupply get _type apply {
        private _vehicle = _vehicles getOrDefault[_x, false];
        if (_vehicle isEqualTo false) then { continue };
        private _gauge = _vehicle call["getResupplyGauge", [_type]];
        if !assert(_gauge isNotEqualTo false) then { continue };
        _gauge params [["_current", 0], ["_max", 0], ["_vanilla", true]];

        if !(_vanilla) then {
            _totalCurrent = _totalCurrent + _current;
            _totalMax = _totalMax + _max;
            _isVanilla = false;
        } else {
            if (_totalMax == 0) then {
                _totalCurrent = _current;
                _totalMax = _max;
            } else {
                _totalCurrent = ((_totalCurrent + _current) / 2);
            };
        };
    };

    _resupply set[_x, createHashMapFromArray([
        ["vehicles", _uuids],
        ["current", _totalCurrent],
        ["max", _totalMax],
        ["vanilla", _isVanilla]
    ])];
};

TRACE_1(QFUNC(calculateResupply),_resupply);
_self set["_resupply", _resupply];

nil;
