#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = CSTRING(component);
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {QUOTE(A3OVG_ADDON_UI), "AdvDevTools"};
        skipWhenMissingDependencies = 1;
        author = "$STR_A3OVG_Author";
        authors[] = {};
        url = "$STR_A3OVG_URL";
        VERSION_CONFIG;
    };
};

FORWARD(RscControlsGroup);
FORWARD(RscEdit);

class EGVAR(ui,Dialog) {
    class Controls {
        class StatusControlHost: RscControlsGroup {
            class Controls {
                class ADT_DebugInput: RscEdit {
                    idc = 13337;
                    x = QUOTE(UI_FULL_WIDTH - 7 * UI_GRID_W);
                    w = QUOTE(3 * UI_GRID_W - UI_PADDING_X);
                    h = QUOTE(UI_LINE_HEIGHT);
                    colorBackground[] = {1,0,0,1};
                };
            };
        };
    };
};
