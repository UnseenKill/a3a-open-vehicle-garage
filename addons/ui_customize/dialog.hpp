#include "RscDefine.hpp"

FORWARD(RscControlsGroup);
FORWARD(RscText);

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class BG: RscText {
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT);
            colorBackground[] = {1, 0, 1, 0.4};
        };
    };
};
