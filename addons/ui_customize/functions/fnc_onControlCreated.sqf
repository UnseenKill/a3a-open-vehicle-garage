#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_customize_fnc_onControlCreated

Description:
    Called when this addon's "dialog" (controls group) is created

Parameters:
    0: _dialog - Garage dialog display <DISPLAY>
    1: _tabHostCtrl - Control that was created <CONTROL>
    2: _idc - Control IDC <NUMBER>

Optional:

Example:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(onControlCreated),_this);

if !assert(params[
    ["_dialog", nil, [displayNull]],
    ["_tabHostCtrl", nil, [controlNull]],
    ["_idc", nil, [0]]
]) exitWith {};
if !assert(!isNull _dialog) exitWith {};
if !assert(!isNull _tabHostCtrl) exitWith {};

private _controls = _dialog getVariable QEGVAR(ui,controls);

[A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, LINKFUNC(updatePreview)] call EFUNC(ui,subscribeToEvent);

_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED ctrlShow !isPiPEnabled;
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP ctrlShow isPiPEnabled;
_tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP setVariable[QGVAR(camera), [30, 20, 1.15]];

_controls set["customizePicPip", _tabHostCtrl controlsGroupCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP];
_controls set["customizeTabHostCtrl", _tabHostCtrl];

nil;
