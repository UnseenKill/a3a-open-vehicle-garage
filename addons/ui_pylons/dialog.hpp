#include "RscDefine.hpp"

FORWARD(EGVAR(ui,RscText));
FORWARD(RscCheckBox);
FORWARD(RscCombo);
FORWARD(RscControlsGroup);
FORWARD(RscPictureKeepAspect);
FORWARD(RscText);

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class BG: RscText {
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT);
            colorBackground[] = {0, 1, 1, 0.4};
        };

        class PresetsLabel: EGVAR(ui,RscText) {
            text = CSTRING(Presets_Label);
            w = QUOTE(safeZoneW * 0.1);
        };

        class PresetsCombo: RscCombo {
            idc = IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;
            x = QUOTE(safeZoneW * 0.1 + pixelW * 8);
            w = QUOTE(safeZoneW * 0.1);
            h = QUOTE(lineHeight);
        };

        class MirrorLabel: EGVAR(ui,RscText) {
            text = "$STR_3DEN_Object_Attribute_PylonsMirror_displayName";
            tooltip = "$STR_3DEN_Object_Attribute_PylonsMirror_tooltip";
            x = QUOTE(lineHeight * SCALE_FACTOR_X * 0.5 + pixelW * 8);
            y = QUOTE(lineHeight + pixelH * 8);
            w = QUOTE(safeZoneW * 0.1);
        };

        class MirrorCheckbox: RscCheckBox {
            idc = IDC_RSCGARAGEDIALOG_CHECKBOX_TAB_PYLONS_MIRROR;
            x = 0;
            y = QUOTE(lineHeight + pixelH * 8);
            w = QUOTE(lineHeight * SCALE_FACTOR_X * 0.5);
            h = QUOTE(lineHeight * SCALE_FACTOR_Y * 0.5);
        };

        class Picture: RscPictureKeepAspect {
            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_PYLONS;
            x = QUOTE(((safeZoneW * 0.6 - pixelW * 24) - (125 * pixelW * pixelGrid * 0.75)) / 2);
            y = QUOTE(((safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2) - (90 * pixelW * pixelGrid * 0.75)) / 2);
            w = QUOTE(125 * pixelW * pixelGrid * 0.75);
            h = QUOTE(90 * pixelW * pixelGrid * 0.75);
        };

        class DynamicPylonsHostGroup: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_PYLONS_DYNAMICPYLONSHOST;
            x = QUOTE(((safeZoneW * 0.6 - pixelW * 24) - (125 * pixelW * pixelGrid * 0.75)) / 2);
            y = QUOTE(((safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2) - (90 * pixelW * pixelGrid * 0.75)) / 2);
            w = QUOTE(125 * pixelW * pixelGrid * 0.75);
            h = QUOTE(90 * pixelW * pixelGrid * 0.75);
        };
    };
};
