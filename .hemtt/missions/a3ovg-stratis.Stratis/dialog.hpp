#include "\z\a3ovg\addons\ui\RscDefine.hpp"

FORWARD(RscActivePictureKeepAspect);
FORWARD(RscButton);
FORWARD(RscControlsGroup);
FORWARD(RscLine);
FORWARD(RscPicture);
FORWARD(RscPictureKeepAspect);
FORWARD(RscStructuredText);
FORWARD(RscText);
FORWARD(RscTree);

// Uncomment the define to suppress all onLoad and onUnload events; used for
// testing layouting of the dialog, only.
#ifndef __EVIL_BITCH_MONSTER_OF_DEATH__
    #define ONLOAD(fnc) onLoad = fnc
    #define ONUNLOAD(fnc) onUnload = fnc
#else
    #define ONLOAD(fnc) __empty0__ = fnc
    #define ONUNLOAD(fnc) __empty1__ = fnc
#endif // __EVIL_BITCH_MONSTER_OF_DEATH__

class GVAR(RscButton): RscButton {
    sizeEx = QUOTE(UI_GRID_H);
    FONT_DEFAULT;
};

class GVAR(RscButtonClose): GVAR(RscButton) {
    colorBackground[] = PRGB(GUI_BCG_RGB,1);
    colorBackgroundActive[] = PRGBA(IGUI_BCG_RGB);
    colorBackgroundDisabled[] = PRGB(IGUI_BCG_RGB,0.5);
};

class GVAR(RscButtonDefault): GVAR(RscButton) {
    colorBackground[] = PRGBA(IGUI_BCG_RGB);
    colorBackgroundActive[] = PRGBA(GUI_BCG_RGB);
    colorBackgroundDisabled[] = PRGB(IGUI_BCG_RGB,0.5);
    sizeEx = QUOTE(UI_FONT_SIZE_NORMAL);
};

class GVAR(RscButtonMini): RscActivePictureKeepAspect {
    y = QUOTE(UI_PADDING_Y);
    w = QUOTE(UI_GRID_H);
    h = QUOTE(UI_GRID_H);
    sizeEx = QUOTE(UI_GRID_H);
    colorActive[] = PRGB(GUI_BCG_RGB,1);
    FONT_DEFAULT;
};

class GVAR(RscTextBackground): RscText {
    colorBackground[] = {0,0,0,0.25};
    FONT_DEFAULT;
};

class GVAR(RscTextTitle): RscText {
    sizeEx = QUOTE(UI_FONT_SIZE_NORMAL);
    colorBackground[] = PRGBA(GUI_BCG_RGB);
    FONT_DEFAULT;
};

class GVAR(RscTitleBar): RscText {
    w = QUOTE(2);
    h = QUOTE(UI_LINE_HEIGHT);
    sizeEx = QUOTE(UI_GRID_H);
    colorBackground[] = PRGB(GUI_BCG_RGB,1);
    FONT_DEFAULT;
};

class GVAR(Dialog) {
    idd = IDD_GARAGE_DIALOG;
    movingEnable = 1;

    ONLOAD(QUOTE(call FUNC(dialogOnLoad)));
    ONUNLOAD(QUOTE(call FUNC(dialogOnUnload)));

    class Controls {
        class AllControls: RscControlsGroup {
            x = -0.5;
            y = -0.25;
            w = QUOTE(UI_FULL_WIDTH);
            h = QUOTE(UI_FULL_HEIGHT);

            class Controls {
                class Background: GVAR(RscTextBackground) {
                    w = QUOTE(UI_FULL_WIDTH);
                    h = QUOTE(UI_FULL_HEIGHT);
                    colorBackground[] = {1,0,1,0.25};
                };

                class TitleControlHost: RscControlsGroup {
                    w = QUOTE(UI_FULL_WIDTH);
                    h = QUOTE(UI_LINE_HEIGHT);

                    class Controls {
                        class Title: GVAR(RscTitleBar) {
                            text = CSTRING(GarageDialog_TitleMain_Label);
                            moving = 1;
                            FONT_DEFAULT_BOLD;
                        };

                        class Branding: GVAR(RscTitleBar) {
                            text = CSTRING(GarageDialog_TitlePoweredBy_Label);
                            x = 1;
                            w = 1;
                            style = QUOTE(ST_RIGHT);
                        };
                    };
                };

                class MainControlHost: RscControlsGroup {
                    idc = IDC_RSCGARAGEDIALOG_GROUP_MAIN;
                    x = QUOTE(UI_PADDING_X);
                    y = QUOTE(UI_LINE_HEIGHT + UI_PADDING_Y);
                    w = QUOTE(UI_FULL_WIDTH - 2 * UI_PADDING_X);
                    h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);

                    class Controls {
                        class PanelLeft: RscControlsGroup {
                            w = QUOTE(8 * UI_GRID_W);
                            h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);

                            class Controls {
                                class PanelTitle: GVAR(RscTextTitle) {
                                    text = CSTRING(GarageDialog_PanelLeftTitle_Label);
                                    w = QUOTE(8 * UI_GRID_W);
                                    h = QUOTE(UI_GRID_H);
                                };

                                class MiniButtons: RscControlsGroup {
                                    y = QUOTE(UI_GRID_H + UI_PADDING_Y);
                                    w = QUOTE(8 * UI_GRID_W);
                                    h = QUOTE(UI_GRID_H + 2 * UI_PADDING_Y);

                                    class Controls {
                                        class BG: RscText {
                                            w = QUOTE(8 * UI_GRID_W);
                                            h = QUOTE(UI_GRID_H + 2 * UI_PADDING_Y);
                                            colorBackground[] = {1,0,0,1};
                                            deletable = 1;
                                        };

                                        /*class MiniButton1: GVAR(RscButtonMini) {
                                            text = "\A3\Ui_f\data\GUI\Rsc\RscDisplayDynamicGroups\Lock.paa";
                                        };

                                        class MiniButton2: GVAR(RscButtonMini) {
                                            x = QUOTE(UI_GRID_W);
                                            tooltip = CSTRING(GarageDialog_BtnMiniRename_Label);
                                            text = "\z\a3ovg\addons\ui\icons\action-edit.paa";
                                        };

                                        class MiniButton3: GVAR(RscButtonMini) {
                                            x = QUOTE(2 * UI_GRID_W);
                                            tooltip = CSTRING(GarageDialog_BtnMiniRearm_Label);
                                            text = "\A3\Ui_F\data\IGUI\Cfg\Actions\reammo_ca.paa";
                                        };*/
                                    };
                                };

                                class VehicleList: RscTree {
                                    idc = IDC_RSCGARAGEDIALOG_LIST_VEHICLES;
                                    y = QUOTE(2 * UI_GRID_H + 4 * UI_PADDING_Y);
                                    w = QUOTE(8 * UI_GRID_W);
                                    h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 7 * UI_PADDING_Y - 3 * UI_GRID_H);
                                    colorBackground[] = {0,0,0,0.4};
                                };

                                class Buttons: RscControlsGroup {
                                    y = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y - UI_GRID_H);
                                    w = QUOTE(8 * UI_GRID_W);
                                    h = QUOTE(UI_GRID_H);

                                    class Controls {
                                        class ButtonSpawn: GVAR(RscButtonDefault) {
                                            idc = IDC_RSCGARAGEDIALOG_BTN_SPAWN;
                                            text = CSTRING(GarageDialog_BtnSpawn_Label);
                                            w = QUOTE(4 * UI_GRID_W - 0.5 * UI_PADDING_X);
                                            h = QUOTE(UI_GRID_H);

                                            GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED;
                                        };

                                        class ButtonLock: ButtonSpawn {
                                            idc = IDC_RSCGARAGEDIALOG_BTN_LOCK;
                                            text = CSTRING(GarageDialog_BtnLock_Label);
                                            tooltip = CSTRING(GarageDialog_BtnLock_Tooltip);
                                            x = QUOTE(4 * UI_GRID_W + 0.5 * UI_PADDING_X);

                                            GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED;
                                        };
                                    };
                                };
                            };
                        };

                        class PanelMain: RscControlsGroup {
                            x = QUOTE(8 * UI_GRID_W + UI_PADDING_X);
                            w = QUOTE(UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W);
                            h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);

                            class Controls {
                                /*class BG: RscText {
                                    w = QUOTE(UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W);
                                    h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);
                                    colorBackground[] = {0,0,0,0.4};
                                };*/

                                class TabButtonsControlHost: RscControlsGroup {
                                    w = QUOTE(UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W);
                                    h = QUOTE(UI_GRID_H);

                                    class Controls {

                                    };
                                };

                                class TabHostControlHost: RscControlsGroup {
                                    idc = IDC_RSCGARAGEDIALOG_GROUP_TABHOST;
                                    y = QUOTE(UI_GRID_H + UI_PADDING_Y);
                                    w = QUOTE(UI_TABHOSTCTL_WIDTH);
                                    h = QUOTE(UI_TABHOSTCTL_HEIGHT);

                                    class Controls {
                                        class TabWait: RscControlsGroup {
                                            idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT;
                                            fade = 1;
                                            w = QUOTE(UI_TABHOSTCTL_WIDTH);
                                            h = QUOTE(UI_TABHOSTCTL_HEIGHT);

                                            class Controls {
                                                class Hourglass: RscPictureKeepAspect {
                                                    text = "\z\a3ovg\addons\ui\icons\wait-large-hourglass.paa";
                                                    x = QUOTE(safeZoneW * 0.2);
                                                    y = QUOTE(safeZoneH * 0.2);
                                                    w = QUOTE(safeZoneW * 0.2);
                                                    h = QUOTE(safeZoneH * 0.2);
                                                };
                                            };
                                        };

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
                                                    w = QUOTE(3 * UI_GRID_W);
                                                    h = QUOTE(3 * UI_GRID_H);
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
                                    };
                                };
                            };
                        };
                    };
                };

                class StatusControlHost: RscControlsGroup {
                    x = 0;
                    y = QUOTE(UI_FULL_HEIGHT - UI_LINE_HEIGHT);
                    w = QUOTE(UI_FULL_WIDTH);
                    h = QUOTE(UI_LINE_HEIGHT);

                    class Controls {
                        class StatusBar0: GVAR(RscTitleBar) {
                            idc = IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0;
                            w = QUOTE(UI_FULL_WIDTH - 4 * UI_GRID_W - UI_PADDING_X);
                            h = QUOTE(UI_LINE_HEIGHT);
                        };

                        class StatusBar1: StatusBar0 {
                            idc = IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1;
                            fade = 1;
                        };

                        class BtnClose: GVAR(RscButtonClose) {
                            idc = IDC_RSCGARAGEDIALOG_BTN_CLOSE;
                            text = CSTRING(GarageDialog_BtnClose_Label);
                            x = QUOTE(UI_FULL_WIDTH - 4 * UI_GRID_W);
                            w = QUOTE(4 * UI_GRID_W);
                            h = QUOTE(UI_LINE_HEIGHT);
                            action = "closeDialog 0";
                        };
                    };
                };
            };
        };
    };
};
