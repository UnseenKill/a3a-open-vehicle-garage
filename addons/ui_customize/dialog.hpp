#include "RscDefine.hpp"

FORWARD(RscActivePictureKeepAspect);
FORWARD(EGVAR(ui,RscButtonDefault));
FORWARD(RscCombo);
FORWARD(RscControlsGroup);
FORWARD(RscFrame);
FORWARD(RscListNBox);
FORWARD(RscPicture);
FORWARD(RscText);

class GVAR(RscFrame): RscFrame {
    sizeEx = QUOTE(0.75 * UI_LINE_HEIGHT);
    FONT_DEFAULT;
};

class GVAR(RscListNBox): RscListNBox {
    sizeEx = QUOTE(0.75 * UI_LINE_HEIGHT);

    columns[] = {QUOTE(UI_GRID_W + 2 * UI_PADDING_X)};
    drawSideArrows = 0;
    idcLeft = -2;
    idcRight = -2;
    tooltipPerColumn = 0;

    FONT_DEFAULT;
};

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class PipDisabledHint: RscText {
            idc = IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED;
            style = QUOTE(ST_MULTI + ST_CENTER);
            text = CSTRING(PipDisabledHint_Label);
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
            sizeEx = QUOTE(UI_FONT_SIZE_LARGE);
            colorBackground[] = {0,0,0,1};
            colorText[] = {1,1,1,1};
        };

        class CamPlaceholder: RscPicture {
            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP;
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
            text = "#(rgb,8,8,3)color(0,0,0,1)";
        };

        class CamFrame: RscFrame {
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
        };

        class CameraButtonsGroup: RscControlsGroup {
            w = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);

            class Controls {
                class RotateCCW: RscActivePictureKeepAspect {
                    idc = IDC_RSCGARAGEDIALOG_BTN_ROTATE_CCW;
                    text = QPATHTOEF(ui,icons\rotate-ccw.paa);
                    tooltip = CSTRING(Preview_RotateCCW);
                    y = QUOTE(UI_TABHOSTCTL_HEIGHT - 10 * UI_LINE_HEIGHT);
                    w = QUOTE(2 * UI_GRID_W);
                    h = QUOTE(2 * UI_LINE_HEIGHT);
                };

                class RotateCW: RotateCCW {
                    idc = IDC_RSCGARAGEDIALOG_BTN_ROTATE_CW;
                    text = QPATHTOEF(ui,icons\rotate-cw.paa);
                    tooltip = CSTRING(Preview_RotateCW);
                    x = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_GRID_W);
                };

                class PitchDown: RscActivePictureKeepAspect {
                    idc = IDC_RSCGARAGEDIALOG_BTN_ROTATE_PITCH_DOWN;
                    text = QPATHTOEF(ui,icons\rotate-pitch-down.paa);
                    tooltip = CSTRING(Preview_RotatePitchDown);
                    x = QUOTE((UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W) / 2 - 2 * UI_GRID_W);
                    w = QUOTE(2 * UI_GRID_W);
                    h = QUOTE(2 * UI_LINE_HEIGHT);
                };

                class PitchUp: PitchDown {
                    idc = IDC_RSCGARAGEDIALOG_BTN_ROTATE_PITCH_UP;
                    text = QPATHTOEF(ui,icons\rotate-pitch-up.paa);
                    tooltip = CSTRING(Preview_RotatePitchUp);
                    x = QUOTE((UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W) / 2);
                };
            };
        };

        class ColorGroup: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_GROUP_COLORS;
            x = QUOTE(UI_PADDING_X);
            y = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
            w = QUOTE(6 * UI_GRID_W);
            h = QUOTE(3.5 * UI_LINE_HEIGHT);

            class Controls {
                class ColorFrame: GVAR(RscFrame) {
                    text = CSTRING(Colors_Label);

                    w = QUOTE(6 * UI_GRID_W);
                    h = QUOTE(3.5 * UI_LINE_HEIGHT);
                };

                class ColorDropdown: RscCombo {
                    idc = IDC_RSCGARAGEDIALOG_COMBO_TAB_PREVIEW_COLORS;
                    x = QUOTE(2 * UI_PADDING_X);
                    y = QUOTE(UI_LINE_HEIGHT);
                    w = QUOTE(6 * UI_GRID_W - 4 * UI_PADDING_X);
                    h = QUOTE(UI_LINE_HEIGHT);
                };

                class ColorPreviousBtn: EGVAR(ui,RscButtonDefault) {
                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_PREVIEW_PREV_COLOR;
                    text = "<<<";
                    x = QUOTE(2 * UI_PADDING_X);
                    y = QUOTE(2 * UI_LINE_HEIGHT + UI_PADDING_Y);
                    w = QUOTE(2.5 * UI_GRID_W);
                    h = QUOTE(UI_LINE_HEIGHT);
                };

                class ColorNextBtn: ColorPreviousBtn {
                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_PREVIEW_NEXT_COLOR;
                    text = ">>>";
                    x = QUOTE(3.5 * UI_GRID_W - 2 * UI_PADDING_X);
                };
            };
        };

        class ComponentsGroup: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_GROUP_COMPONENTS;
            x = QUOTE(UI_TABHOSTCTL_WIDTH - 6 * UI_GRID_W + UI_PADDING_X);
            w = QUOTE(6 * UI_GRID_W - UI_PADDING_X);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);

            class Controls {
                class ComponentsFrame: GVAR(RscFrame) {
                    w = QUOTE(6 * UI_GRID_W - UI_PADDING_X);
                    h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT);
                    text = CSTRING(Components_Label);
                };

                class ComponentsList: GVAR(RscListNBox) {
                    idc = IDC_RSCGARAGEDIALOG_LIST_COMPONENTS;
                    x = QUOTE(UI_PADDING_X);
                    y = QUOTE(UI_GRID_H);
                    w = QUOTE(6 * UI_GRID_W - 3 * UI_PADDING_X);
                    h = QUOTE(UI_TABHOSTCTL_HEIGHT - 8 * UI_LINE_HEIGHT - UI_GRID_H - UI_PADDING_Y);
                };
            };
        };
    };
};
