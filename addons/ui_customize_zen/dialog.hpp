#include "RscDefine.hpp"

FORWARD(EGVAR(ui,RscButtonDefault));
FORWARD(RscControlsGroup);

class EGVAR(ui_customize,TabControl): RscControlsGroup {
    class Controls {
        class ButtonCustomizeInZenGarage: EGVAR(ui,RscButtonDefault) {
            idc = IDC_RSCGARAGEDIALOG_BUTTON_CUSTOMIZE_IN_ZEN_GARAGE;
            text = CSTRING(ButtonCustomizeInZenGarage_Label);
            tooltip = CSTRING(ButtonCustomizeInZenGarage_Tooltip);
            x = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W + UI_PADDING_X);
            y = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT + UI_PADDING_Y);
            w = QUOTE(6 * UI_GRID_W - UI_PADDING_X);
            h = QUOTE(UI_LINE_HEIGHT);
        };
    };
};
