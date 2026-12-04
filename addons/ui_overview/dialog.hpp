#include "RscDefine.hpp"

FORWARD(RscControlsGroup);
FORWARD(RscLine);
FORWARD(RscPicture);
FORWARD(RscPictureKeepAspect);
FORWARD(RscStructuredText);
FORWARD(RscText);

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class BG: RscText {
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT);
            colorBackground[] = {1,0,0,0.5};
        };

        class VehiclePicture: RscPictureKeepAspect {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC;
            text = "\A3\Soft_F\MRAP_01\Data\UI\MRAP_01_hmg_F_ca.paa";
            x = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_GRID_W);
            w = QUOTE(8 * UI_GRID_W);
            h = QUOTE(8 * UI_GRID_H);
        };

        class VehicleName: RscStructuredText {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_NAME;
            text = "Hunter HMG";
            x = 0;
            y = 0;
            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
            h = QUOTE(lineHeight * 1.5);
            sizeEx = QUOTE(safeZoneH * 0.04);
        };

        class VehicleAuthor: RscStructuredText {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_AUTHOR;
            text = "By: Red Hammer Studios";
            x = 0;
            y = QUOTE(lineHeight * 1.5);
            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
            h = QUOTE(lineHeight * 1.5);
            sizeEx = QUOTE(safeZoneH * 0.03);
        };

        class S0: RscLine {
            x = 0;
            y = QUOTE(lineHeight * 3);
            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
            h = 0;
        };

        class VehicleEditorPreview: RscPicture {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC_EDITORPREVIEW;
            text = "\A3\EditorPreviews_F\Data\CfgVehicles\B_MRAP_01_hmg_F.jpg";
            x = QUOTE(safeZoneW * 0.42 - pixelW * 24);
            y = QUOTE(3 * lineHeight + pixelH * 8);
            w = QUOTE(safeZoneW * 0.18);
            h = QUOTE(safeZoneH * 0.18);
        };

        class VehicleDynamicText: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_GROUP_DYNAMICTEXTHOST;
            x = 0;
            y = QUOTE(6 * lineHeight);
            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
            h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 8);
            sizeEx = QUOTE(safeZoneH * 0.02);
        };
    };
};
