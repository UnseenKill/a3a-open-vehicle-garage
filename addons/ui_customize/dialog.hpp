#include "RscDefine.hpp"

FORWARD(RscControlsGroup);
FORWARD(RscFrame);
FORWARD(RscPicture);
FORWARD(RscText);

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class PipDisabledHint: RscText {
            idc = IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED;
            style = QUOTE(ST_MULTI + ST_CENTER);
            text = CSTRING(PipDisabledHint_Label);
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_LINE_HEIGHT);
            sizeEx = QUOTE(UI_FONT_SIZE_LARGE);
            colorBackground[] = {0,0,0,1};
            colorText[] = {1,1,1,1};
        };

        class CamPlaceholder: RscPicture {
            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP;
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_LINE_HEIGHT);
            text = "#(rgb,8,8,3)color(0,0,0,1)";
        };

        class CamFrame: RscFrame {
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_LINE_HEIGHT);
        };
    };
};
