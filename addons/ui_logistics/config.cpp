#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {QUOTE(A3OVG_ADDON_UI)};
        author = "$STR_A3OVG_Author";
        authors[] = {};
        url = "$STR_A3OVG_URL";
        VERSION_CONFIG;
    };
};

FORWARD(RscProgress);
FORWARD(EGVAR(ui,RscText));

class GVAR(RscFuelStatusText): EGVAR(ui,RscText) {
    style = ST_CENTER;
};

class GVAR(RscProgress): RscProgress {
    colorBar[] = PRGB(GUI_BCG_RGB,0.75);
    colorFrame[] = {1,1,1,1};
    onLoad = "(_this # 0) progressSetPosition 0";
};

#include "CfgEventHandlers.hpp"
