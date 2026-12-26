#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_ui_fnc_dialogTreeOnUpdateTOC

Description:
    Event handler for A3OVG_EVENT_UI_TOCUPDATE to update the vehicle tree control
    when the Table of Contents (TOC) is updated.

Parameters:
    0: _toc - new TOC <HASHMAP>

Optional:

Injected parameters (_thisArgs):
    0: _treeView - Vehicle tree control <CONTROL>

Returns:
    Nothing

Environment:
    Client, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
A3OVG_UI_FUNCTION_PREAMBLE(QFUNC(dialogTreeOnUpdateTOC),_dialog);

if !assert(params[
    ["_toc", nil, [createHashMap]]
]) exitWith {};

if !assert(_thisArgs params[
    ["_treeView", nil, [controlNull]]
]) exitWith {};

if !assert(!isNull _treeView) exitWith {};

// Grab vehicle preselection UUID out of thin air
private _preselectionPath = [];
private _preselectionUUID = missionNamespace getVariable[QGVAR(vehiclePreselectionUUID), ""];
missionNamespace setVariable[QGVAR(vehiclePreselectionUUID), nil];

// Populate tree view with TOC data
tvClear _treeView;
private _sorted = [_toc] call EFUNC(garage,sortTOC);

if !assert(_sorted params[
    ["_uniqueCategories", nil, [[]]],
    ["_entries", nil, [[]]]
]) exitWith {};

private _categoryToNodeMap = createHashMap;
_uniqueCategories apply {
    private _node = _treeView tvAdd[[], _x get "displayName"];
    _treeView tvSetPicture[[_node], _x get "icon"];
    _treeView tvSetData[[_node], _x get "name"];
    _categoryToNodeMap set[_x get "name", _node];
};

_entries apply {
    if !assert(_x params[
        ["_uuid", nil, [""]],
        ["_data", nil, [createHashMap]]
    ]) then { continue };

    private _parentNode = _categoryToNodeMap get(_data get "category");
    private _index = _treeView tvAdd[[_parentNode], _data get "displayName"];

    if isClass(configFile >> "CfgVehicles" >> (_data get "class")) then {
        _treeView tvSetData[[_parentNode, _index], _uuid];
    } else {
        _treeView tvSetColor[[_parentNode, _index], [0.5, 0.5, 0.5, 1]];
        _treeView tvSetTooltip[[_parentNode, _index], format[LLSTRING(GarageDialog_Status_VehicleClassUnknown), _data get "class"]];
    };

    if (_uuid isEqualTo _preselectionUUID) then {
        _preselectionPath = [_parentNode, _index];
    };

    TRACE_3("TOC",_uuid,_index,_data get "displayName");
};

[_treeView, []] call FUNC(dialogTreeOnSelChanged);

if (_preselectionPath isNotEqualTo []) then {
    [{
        params["_path", "_treeView"];

        private _parent = +_path;
        _parent deleteAt[-1];

        private _category = _treeView tvData _parent;

        _treeView getVariable QGVAR(loading) set[_category, _treeView tvText _parent];

        [_treeView, _parent, _category, {
            params["_path", "_treeView"];
            _treeView tvSetCurSel _path;

            [FUNC(dialogSwitchTabIndex), [1]] call CBA_fnc_execNextFrame;
        }, _this] call FUNC(dialogFetchCategory);

        TRACE_3("TOC Preselection",_category,_parent,_treeView);
    }, [_preselectionPath, _treeView]] call CBA_fnc_execNextFrame;
};

nil;
