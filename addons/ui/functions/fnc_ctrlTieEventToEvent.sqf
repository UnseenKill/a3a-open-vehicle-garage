#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_ctrlTieEventToEvent

Description:
    Tie a control's UI event to CBA event

Parameters:
    0: _idcOrControl - IDC of a control or control object <NUMBER,CONTROL>
    1: _uiEvent - UI event name <STRING>
    2: _cbaEvent - CBA event name <STRING>

Optional:

Example:
    (begin example)
    [_control, "LBSelChanged", A3OVG_EVENT_UI_TOCUPDATE] call FUNC(ctrlTieEventToEvent);
    [IDC_RSCGARAGEDIALOG_BTN_LOCK, "ButtonClick", A3OVG_EVENT_UI_TOCUPDATE] call FUNC(ctrlTieEventToEvent);
    (end example)

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(ctrlTieEventToEvent),_this);

if !assert(params[
    ["_idcOrControl", nil, [controlNull, 0]],
    ["_uiEvent", nil, [""]],
    ["_cbaEvent", nil, [""]]
]) exitWith {};

if (_idcOrControl isEqualType 0) then {
    _idcOrControl = uiNamespace getVariable QGVAR(dialog) displayCtrl _idcOrControl;
};

if !assert(!isNil "_idcOrControl") exitWith {};
if !assert(!isNull _idcOrControl) exitWith {};

private _events = _idcOrControl getVariable QGVAR(tiedEvents);

if (isNil "_events") then {
    _events = createHashMap;
    _idcOrControl setVariable[QGVAR(tiedEvents), _events];
};

if !assert(!(_uiEvent in _events)) exitWith {
    ERROR_2("Event %1 already tied to control %2",_uiEvent,_idcOrControl);
};

_events set[_uiEvent, _cbaEvent];

TRACE_3(QFUNC(ctrlTieEventToEvent),_idcOrControl,_uiEvent,_cbaEvent);

_idcOrControl ctrlAddEventHandler[_uiEvent, {
    params["_control"];
    private _events = _control getVariable QGVAR(tiedEvents);
    private _cbaEvent = _events get _thisEvent;

    TRACE_3("[tied event]",_control,_thisEvent,_cbaEvent);

    [_cbaEvent, _this] call EFUNC(core,triggerLocalEvent);
}];

nil;
