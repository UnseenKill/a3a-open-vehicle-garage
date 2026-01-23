#include "..\script_component.hpp"
#include "..\ui_define.hpp"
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

INFO("Garage Dialog setting up...");

private["_configs"];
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
    // A3OVG_EVENT_GARAGE_CHANGED_AFTER()
    [A3OVG_EVENT_GARAGE_CHANGED_AFTER, { call FUNC(dialogOnEventGarageChanged) }],
    // Buttons event handlers
    [A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED, { call FUNC(dialogButtonLockOnClicked) }],
    [A3OVG_EVENT_UI_BUTTON_MINIREARM_CLICKED, { call FUNC(dialogButtonResupplyOnClicked) }],
    [A3OVG_EVENT_UI_BUTTON_MINIREFUEL_CLICKED, { call FUNC(dialogButtonResupplyOnClicked) }],
    [A3OVG_EVENT_UI_BUTTON_MINIREPAIR_CLICKED, { call FUNC(dialogButtonResupplyOnClicked) }],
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

// Control variables setup
_configs = [configFile >> QGVAR(Dialog), {
    isClass(_config >> QGVAR(controlVariables))
}] call EFUNC(util,scourConfig);

_configs apply {
    private _idc = getNumber(_x >> "idc");
    private _control = _display displayCtrl _idc;

    TRACE_2(QFUNC(dialogSetup),_idc,_control);

    if assert(_control isEqualType controlNull) then {
        configProperties[_x >> QGVAR(controlVariables), "true", true] apply {
            private _varName = configName _x;
            private _varValue = switch true do {
                case isArray(_x): { getArray _x };
                case isNumber(_x): { getNumber _x };
                case isText(_x): { getText _x };
                default { nil };
            };

            TRACE_3(QFUNC(dialogSetup),_idc,_varName,_varValue);
            _control setVariable[_varName, _varValue];
        };
    };
};

// Buttons dialog config event handlers setup
_configs = [configFile >> QGVAR(Dialog), {
    isText(_config >> QGVAR(buttonClickEvent));
}] call EFUNC(util,scourConfig);

_configs apply {
    private _idc = getNumber(_x >> "idc");
    private _control = _display displayCtrl _idc;

    TRACE_2(QFUNC(dialogSetup),_idc,_control);

    if assert(_control isEqualType controlNull) then {
        _control setVariable[QGVAR(buttonClickEvent), getText(_x >> QGVAR(buttonClickEvent))];
        _control ctrlAddEventHandler["ButtonClick", {
            params["_control"];
            TRACE_1(_control getVariable QGVAR(buttonClickEvent),_control);
            [_control getVariable QGVAR(buttonClickEvent), [_control, uiNamespace getVariable QGVAR(dialog)]] call EFUNC(core,localEvent);
        }];
    };
};

nil;
