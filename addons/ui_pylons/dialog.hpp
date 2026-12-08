#include "RscDefine.hpp"

FORWARD(EGVAR(ui,RscText));
FORWARD(RscCheckBox);
FORWARD(RscCombo);
FORWARD(RscControlsGroup);
FORWARD(RscFrame);
FORWARD(RscPictureKeepAspect);
FORWARD(RscText);

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        #define UI_PREVIEW_X QUOTE((UI_TABHOSTCTL_WIDTH - PICTURE_W) / 2)
        #define UI_PREVIEW_Y QUOTE(UI_GRID_H * 4)
        #define UI_PREVIEW_W QUOTE(PICTURE_W)
        #define UI_PREVIEW_H QUOTE(PICTURE_H)

        class PresetsLabel: EGVAR(ui,RscText) {
            text = CSTRING(Presets_Label);
            w = QUOTE(4 * UI_GRID_W);
        };

        class PresetsCombo: RscCombo {
            idc = IDC_RSCGARAGEDIALOG_TAB_PYLONS_COMBO_PRESETS;
            x = UI_PREVIEW_X;
            w = QUOTE(8 * UI_GRID_W);
            h = QUOTE(UI_GRID_H);
        };

        class MirrorLabel: EGVAR(ui,RscText) {
            text = "$STR_3DEN_Object_Attribute_PylonsMirror_displayName";
            tooltip = "$STR_3DEN_Object_Attribute_PylonsMirror_tooltip";
            x = QUOTE(9 * UI_PADDING_X);
            y = QUOTE(UI_GRID_H + UI_PADDING_Y);
            w = QUOTE(4 * UI_GRID_W);
            h = QUOTE(UI_GRID_H);
        };

        class MirrorCheckbox: RscCheckBox {
            idc = IDC_RSCGARAGEDIALOG_TAB_PYLONS_CHECKBOX_MIRROR;
            x = QUOTE(UI_PADDING_X);
            y = QUOTE(UI_GRID_H + UI_PADDING_Y);
            w = QUOTE(8 * UI_PADDING_X);
            h = QUOTE(8 * UI_PADDING_Y);
        };

        class PreviewBackground: RscText {
            x = UI_PREVIEW_X;
            y = UI_PREVIEW_Y;
            w = UI_PREVIEW_W;
            h = UI_PREVIEW_H;
            colorBackground[] = {0.475, 0.522, 0.506, 1};
        };

        class Picture: RscPictureKeepAspect {
            idc = IDC_RSCGARAGEDIALOG_TAB_PYLONS_AIRCRAFT_PICTURE;
            x = UI_PREVIEW_X;
            y = UI_PREVIEW_Y;
            w = UI_PREVIEW_W;
            h = UI_PREVIEW_H;
        };

        class Frame: RscFrame {
            x = UI_PREVIEW_X;
            y = UI_PREVIEW_Y;
            w = UI_PREVIEW_W;
            h = UI_PREVIEW_H;
        };

        class DynamicPylonsHostGroup: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_TAB_PYLONS_GROUP_DYNAMICPYLONSHOST;
            x = UI_PREVIEW_X;
            y = UI_PREVIEW_Y;
            w = UI_PREVIEW_W;
            h = UI_PREVIEW_H;
        };
    };
};
