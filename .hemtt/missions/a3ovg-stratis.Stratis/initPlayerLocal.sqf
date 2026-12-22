#define DEBUG_MODE_FULL
#include "script_component.hpp"

// Wait Until Mission Starts And Player Is Player
waitUntil { time > 0 };
if (!isDedicated && player != player) then { waitUntil { player == player && alive player } };

player addAction[
    "<img image=""\A3\ui_f\data\GUI\Rsc\RscDisplayArsenal\spaceGarage_ca.paa"" size=""1.6"" shadow=""2"" /> Open vehicle garage",
    FUNCMAIN(openGarage), nil,
    -200, false, true, "",
    QUOTE(isNull cursorObject && isNull cursorTarget)
];

player addAction["Save garage", {
    private _garage = [] call FUNCMAIN(getGarage);
    _garage call["save", []];
    hint "Garage saved";
    [{ hint "" }, nil, 3] call CBA_fnc_waitAndExecute;
}, nil, -200, false, true, "", QUOTE(isNull cursorObject && isNull cursorTarget)];

player addAction["Run local 'script.sqf'", {
    [] call compile preprocessFileLineNumbers '3den_script.sqf';
}, nil, -200, false, true, "", "true"];
