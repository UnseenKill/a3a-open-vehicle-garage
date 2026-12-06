#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogSetup

Description:
    Set up event handlers and stuff for the Garage Dialog.

Parameters:
    0: _display - The UI dialog display object <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(dialogSetup),_this);

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};

LOG("Garage Dialog setting up...");

private _dialogControls = createHashMapFromArray[
    ["btnSelect", _display displayCtrl IDC_RSCGARAGEDIALOG_BTN_SPAWN],
    ["hostGrpButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_BUTTONS],
    ["hostGrpMiniButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_MINIBTNHOST],
    ["listTabButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_LIST_TAB_BUTTONS],
    ["mainGroup", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_MAIN],
    ["statusBar", [_display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0, _display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1]],
    ["tabHost", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TABHOST],
    ["treeView", _display displayCtrl IDC_RSCGARAGEDIALOG_LIST_VEHICLES],
    ["waitTab", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT]
];

private _eventMap = [
    // A3OVG_EVENT_GARAGE_CHANGED_AFTER()
    [A3OVG_EVENT_GARAGE_CHANGED_AFTER, LINKFUNC(dialogOnEventGarageChanged)],
    // Buttons event handlers
    [A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED, LINKFUNC(dialogButtonLockOnClicked)],
    [A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED, LINKFUNC(dialogButtonSelectOnClicked)],
    // Status bar messages
    [A3OVG_EVENT_UI_PUSHSTATUS, LINKFUNC(dialogPushStatus)],
    // General UI events
    [A3OVG_EVENT_UI_LIST_TAB_BUTTONS_CHANGED, { [A3OVG_EVENT_UI_SELECT_TAB_INDEX, [_this select 1]] call EFUNC(core,localEvent) }],
    [A3OVG_EVENT_UI_RENDER_TAB_BUTTONS, LINKFUNC(dialogRenderTabButtons)],
    [A3OVG_EVENT_UI_SELECT_TAB_INDEX, LINKFUNC(dialogSwitchTabIndex)],
    [A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS, LINKFUNC(dialogOnEventRegisterMiniButtons)],
    [A3OVG_EVENT_UI_VEHICLE_DATACHANGED, LINKFUNC(dialogOnEventVehicleDataChanged)],
    [A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, LINKFUNC(dialogOnEventVehicleSelectionChanged)],
    // Map global event to local UI event
    [A3OVG_EVENT_VEHICLE_DATACHANGED, { [A3OVG_EVENT_UI_VEHICLE_DATACHANGED, _this] call CBA_fnc_localEvent }]
];

// Set up UI namespace variables; keep those low and use the _display instead where applicable
uiNamespace setVariable[QGVAR(dialog), _display];
uiNamespace setVariable[QGVAR(events), _eventMap apply {
    _x params["_event","_handler"];
    [_event, [_event, _handler] call CBA_fnc_addEventHandler];
}];

// ...like so.
_display setVariable[QGVAR(controls), _dialogControls];
_display setVariable[QGVAR(garage), EGVAR(garage,garage)];
_display setVariable[QGVAR(messageIndex), 0];
_display setVariable[QGVAR(messageStack), []];
_display setVariable[QGVAR(vehicles), createHashMap];

// Tie controls to CBA events
[IDC_RSCGARAGEDIALOG_BTN_LOCK, "ButtonClick", A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED] call FUNC(ctrlTieEventToEvent);
[IDC_RSCGARAGEDIALOG_BTN_SPAWN, "ButtonClick", A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED] call FUNC(ctrlTieEventToEvent);
[IDC_RSCGARAGEDIALOG_LIST_TAB_BUTTONS, "ToolBoxSelChanged", A3OVG_EVENT_UI_LIST_TAB_BUTTONS_CHANGED] call FUNC(ctrlTieEventToEvent);

// Call sub-addons (ui_overview et al) to register their tab controls
[_display] call FUNC(dialogRegisterTabControls);
// Call sub-addons (ui_overview et al) to register their mini buttons
[_display] call FUNC(dialogRegisterMiniButtons);

nil;
