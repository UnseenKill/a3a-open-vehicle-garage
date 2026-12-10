#include "RscDefine.hpp"

FORWARD(RscControlsGroup);
FORWARD(RscEdit);
FORWARD(RscPicture);
FORWARD(RscPictureKeepAspect);
FORWARD(RscStructuredText);
FORWARD(RscText);
FORWARD(EGVAR(ui,RscText));

class GVAR(RscEdit): RscEdit {
    canModify = 0;
    shadow = 2;
    style = ST_NO_RECT;
    font = "EtelkaMonospacePro";
};

class GVAR(RscText): EGVAR(ui,RscText) {
    shadow = 2;
};

class GVAR(TabControl): RscControlsGroup {
    w = QUOTE(UI_TABHOSTCTL_WIDTH);
    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

    class Controls {
        class BGTop: RscText {
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(8 * UI_LINE_HEIGHT);
            colorBackground[] = {0.475, 0.522, 0.506, 1};
        };

        class BGGradient: RscPicture {
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            y = QUOTE(8 * UI_LINE_HEIGHT);
            h = QUOTE(8 * UI_LINE_HEIGHT);
            text = QPATHTOEF(ui,icons\overview-bg.paa);
        };

        class VehicleEditorPreview: RscPicture {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC_EDITORPREVIEW;
            text = "\A3\EditorPreviews_F\Data\CfgVehicles\B_MRAP_01_hmg_F.jpg";
            x = QUOTE(UI_TABHOSTCTL_WIDTH - 8 * UI_GRID_W);
            w = QUOTE(8 * UI_GRID_W);
            h = QUOTE(8 * UI_GRID_H);
        };

        class VehicleAuthorLogo: RscPictureKeepAspect {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_PIC;
            text = "\lxrf\data_rf\Logos\arma3_lxrf_logo_ca.paa";
            x = QUOTE(UI_TABHOSTCTL_WIDTH - 2 * UI_GRID_W);
            w = QUOTE(2 * UI_GRID_W);
            h = QUOTE(2 * UI_GRID_H);
        };

        class VehicleName: RscStructuredText {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_NAME;
            text = "<t size='1.75'>Hunter HMG</t>";
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_LINE_HEIGHT * 1.5);
            sizeEx = QUOTE(UI_LINE_HEIGHT * 1.5);
        };

        class VehicleAuthor: RscStructuredText {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_TEXT_AUTHOR;
            text = "By: Red Hammer Studios";
            y = QUOTE(UI_LINE_HEIGHT * 1.5);
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_LINE_HEIGHT * 1.5);
            sizeEx = QUOTE(UI_LINE_HEIGHT);
        };

        class VehicleDynamicText: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_TAB_OVERVIEW_GROUP_DYNAMICTEXTHOST;
            y = QUOTE(4 * UI_LINE_HEIGHT + UI_PADDING_Y);
            w = QUOTE(UI_TABHOSTCTL_WIDTH);
            h = QUOTE(UI_TABHOSTCTL_HEIGHT - 4 * UI_LINE_HEIGHT - UI_PADDING_Y);
            sizeEx = QUOTE(safeZoneH * 0.02);
        };
    };
};
