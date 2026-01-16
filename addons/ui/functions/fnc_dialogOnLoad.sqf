#include "..\script_component.hpp"
#include "..\ui_define.hpp"
/* ----------------------------------------------------------------------------
Function: A3OVG_ui_fnc_dialogOnLoad

Description:
    Function called when the Garage Dialog is loaded. Sets up necessary data
    and UI elements.

Parameters:
    0: _display - Dialog <DISPLAY>

Optional:

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_FUNCTION_PREAMBLE(QFUNC(dialogOnLoad));

if !assert(params[
    ["_display", nil, [displayNull]]
]) exitWith {};
if !assert(!isNull _display) exitWith {};

A3OVG_UI_PUSH_CONTEXT();
if !(["canGarageOpen", [player]] call EFUNC(core,runCallback)) exitWith {
    while { dialog } do { closeDialog 1 };
    ERROR("Garage Dialog load denied: canGarageOpen returned false.");
    [LELSTRING(UI,OpenGarageDenied)] call EFUNC(ui,showHint);
};

INFO("Garage Dialog loading.");

private _dialogControls = createHashMapFromArray[
    ["btnSelect", _display displayCtrl IDC_RSCGARAGEDIALOG_BTN_SPAWN],
    ["customizePicPip", _display displayCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP],
    ["hostGrpButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_BUTTONSHOST],
    ["hostGrpMiniButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_MINIBTNHOST],
    ["hostGrpTabButtons", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_BUTTONSHOST],
    ["mainGroup", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_MAIN],
    ["previewVehiclePicture", _display displayCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_OVERVIEW_VEHICLE],
    ["previewVehicleName", _display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_TAB_OVERVIEW_VEHICLENAME],
    ["previewVehicleCredit", _display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_TAB_OVERVIEW_VEHICLEAUTHOR],
    ["previewVehicleEditorPreview", _display displayCtrl IDC_RSCGARAGEDIALOG_PIC_TAB_OVERVIEW_VEHICLEEDITORPREVIEW],
    ["previewVehicleTextHost", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW_VEHICLEDYNAMICTEXTHOST],
    ["statusBar", [_display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0, _display displayCtrl IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1]],
    ["tabHost", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TABHOST],
    ["treeView", _display displayCtrl IDC_RSCGARAGEDIALOG_LIST_VEHICLES],
    ["waitTab", _display displayCtrl IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT]
];

private _eventMap = [
    // Buttons event handlers
    [A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED, { call FUNC(dialogButtonLockOnClicked) }],
    [A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED, { call FUNC(dialogButtonSelectOnClicked) }],
    // Status bar messages
    [A3OVG_EVENT_UI_PUSHSTATUS, { call FUNC(dialogPushStatus) }],
    // A3OVG_EVENT_UI_VEHICLE_DATACHANGED(Vehicle _vehicle)
    [A3OVG_EVENT_UI_VEHICLE_DATACHANGED, { call FUNC(dialogOnEventVehicleChanged) }]
];

private _garage = EGVAR(garage,garage);

// Set up UI namespace variables; keep those low and use the _display instead where applicable
uiNamespace setVariable[QGVAR(dialog), _display];
uiNamespace setVariable[QGVAR(events), _eventMap apply {
    _x params["_event","_handler"];
    [_event, [_event, _handler] call CBA_fnc_addEventHandler]
}];

// ...like so.
_display setVariable[QGVAR(controls), _dialogControls];
_display setVariable[QGVAR(garage), _garage];
_display setVariable[QGVAR(messageIndex), 0];
_display setVariable[QGVAR(messageStack), []];
_display setVariable[QGVAR(vehicles), createHashMap];

// Force-fade all tab host controls, so `ctrlFade` returns a correct value later on.
allControls (_dialogControls get "tabHost") 
    select {
        (ctrlType _x isEqualTo CT_CONTROLS_GROUP) &&
        { _x getVariable[QGVAR(isMainTabhost), false] }
    } apply {
        _x ctrlSetFade 1;
        _x ctrlCommit 0;
    };

// Set tab switcher buttons events handlers
allControls (_dialogControls get "hostGrpTabButtons") 
    select { ctrlType _x isEqualTo CT_BUTTON && { ctrlIDC _x isNotEqualTo IDC_RSCGARAGEDIALOG_BTN_TAB_DEBUGACTION } }
    apply { _x ctrlAddEventHandler["ButtonClick", { call FUNC(dialogOnTabButtonClick) }] };

// Lock button behavior
[A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED, {
    TRACE_1(A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED,_this);
    _thisArgs params[["_display", nil, [displayNull]]];

    // Call update UI
    private _vehicle = _display getVariable QGVAR(vehicle);

    if !(isNil "_vehicle") then {
        [true] call FUNC(dialogUpdateUI);
    } else {
        [false, false] call FUNC(dialogUpdateUI);
    };
}, [_display]] call FUNC(subscribeToEvent);

// Buttons dialog config event handlers setup
private _buttonsConfigs = [configFile >> QGVAR(Dialog), {
    isText(_config >> QGVAR(buttonClickEvent));
}] call EFUNC(util,scourConfig);

_buttonsConfigs apply {
    private _idc = getNumber(_x >> "idc");
    private _control = _display displayCtrl _idc;

    TRACE_2(QFUNC(dialogOnLoad),_idc,_control);

    if assert(_control isEqualType controlNull) then {
        _control setVariable[QGVAR(buttonClickEvent), getText(_x >> QGVAR(buttonClickEvent))];
        _control ctrlAddEventHandler["ButtonClick", {
            params["_control"];
            TRACE_1(_control getVariable QGVAR(buttonClickEvent),_control);
            [_control getVariable QGVAR(buttonClickEvent), [_control, uiNamespace getVariable QGVAR(dialog)]] call CBA_fnc_localEvent;
        }];
    };
};

// Set dialog to "loading" and trigger loading of TOC from server
[true] call FUNC(dialogSetLoading);
[{
    params["_display","_garage"];

    private _toc = _garage call["getVehicleTOC", []];
    _display setVariable[QGVAR(toc), _toc];

    TRACE_1(QFUNC(dialogOnLoad),_toc);

    if (keys _toc isEqualTo []) exitWith {
        [LLSTRING(GarageDialog_Status_NoVehiclesInGarage)] call FUNC(showHintSingle);
        while { dialog } do { closeDialog 1 };
    };

    [] call FUNC(dialogOnUpdateTOC);
    [false] call FUNC(dialogSetLoading);

}, [_display, _garage]] spawn FUNC(dialogAwaitSync);

nil;
