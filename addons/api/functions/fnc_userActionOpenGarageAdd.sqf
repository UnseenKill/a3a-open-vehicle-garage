#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_userActionOpenGarageAdd

Description:
    Add user action to open garage to any object

Parameters:
    0: _object - Object to which the user action will be added <OBJECT>

Optional:
    1: _priority - Priority of the action <SCALAR> (default: 6)
    2: _range - Range of the action <SCALAR> (default: 15)

Example:
    (begin example)
    [building1] call a3ovg_fnc_userActionOpenGarageAdd;
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNCMAIN(userActionOpenGarageAdd),_this);

if !assert(params[
    ["_object", nil, [objNull]]
]) exitWith {};
if !assert(!isNull _object) exitWith {};

private _priority = param[1, 1.5, [0]];
private _range = param[2, 6, [0]];

[_object, false] call FUNCMAIN(userActionOpenGarageRemove);

private _actionId = _object addAction[
    "",
    QUOTE(call FUNCMAIN(openGarage)),
    nil,
    _priority,
    true,
    true,
    "",
    QUOTE(isNull objectParent _this && {isNil{[ARR_2(QQUOTE(canGarageOpen),[ARR_2(_this,_target)])] call EFUNC(core,runCallback)}}),
    _range
];

_object setUserActionText[
    _actionId,
    format["<img image=""\A3\ui_f\data\GUI\Rsc\RscDisplayArsenal\spaceGarage_ca.paa"" size=""1.6"" shadow=""2"" /> %1", LELSTRING(UI,OpenGarageUA)],
    format["<img size=""2"" image=""\a3\ui_f\data\igui\cfg\simpletasks\types\car_ca.paa"" /> %1", LELSTRING(UI,OpenGarageUA)]
];

_object setVariable[QGVAR(userActionOpenGarageId), _actionId, true];

// Only notify server once; subsequent player connects can add their user
// actions but needn't re-register the garage object
if !(_object in EGVAR(core,garageObjects)) then {
    [_object] remoteExecCall[QEFUNC(core,garageRegisterObject), 2];
};

nil;
