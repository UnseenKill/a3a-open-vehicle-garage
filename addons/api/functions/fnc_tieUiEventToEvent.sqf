#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_fnc_tieUiEventToEvent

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
TRACE_1(QFUNC(tieUiEventToEvent),_this);

call EFUNC(ui,ctrlTieEventToEvent);
