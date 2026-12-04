#include "\z\a3ovg\addons\ui\RscDefine.hpp"

// Forward declarations
#ifndef __A3OVG_IS_3DEN__
    #define FORWARD(x) class x
#else
    #define FORWARD(x) import x
#endif // __A3OVG_IS_3DEN__

FORWARD(RscButton);
FORWARD(RscControlsGroup);
FORWARD(RscText);
#undef FORWARD

// Uncomment the define to suppress all onLoad and onUnload events; used for
// testing layouting of the dialog, only.
//#define __EVIL_BITCH_MONSTER_OF_DEATH__
#ifndef __EVIL_BITCH_MONSTER_OF_DEATH__
    #define ONLOAD(fnc) onLoad = fnc
    #define ONUNLOAD(fnc) onUnload = fnc
#else
    #define ONLOAD(fnc) __empty0__ = fnc
    #define ONUNLOAD(fnc) __empty1__ = fnc
#endif // __EVIL_BITCH_MONSTER_OF_DEATH__

class GVAR(RscButton): RscButton {
    sizeEx = QUOTE(UI_GRID_H);
};

class GVAR(RscButtonDefault): GVAR(RscButton) {
    colorBackground[] = PRGBA(GUI_BCG_RGB);
    colorBackgroundActive[] = PRGBA(GUI_BCG_RGB);
    colorBackgroundDisabled[] = PRGB(GUI_BCG_RGB,0.5);
};

class GVAR(RscTextBackground): RscText {
    colorBackground[] = {0,0,0,0.25};
    FONT_DEFAULT;
};

class GVAR(RscTextTitle): RscText {
    sizeEx = QUOTE(UI_GRID_H);
    colorBackground[] = PRGBA(GUI_BCG_RGB);
    FONT_DEFAULT;
};

class GVAR(RscTitleBar): RscText {
    h = QUOTE(UI_LINE_HEIGHT);
    w = QUOTE(2);
    sizeEx = QUOTE(UI_GRID_H);
    colorBackground[] = PRGB(GUI_BCG_RGB,1);
    FONT_DEFAULT;
};

class GVAR(Dialog) {
    idd = IDD_GARAGE_DIALOG;
    movingEnable = 1;

    //ONLOAD(QUOTE(call FUNC(dialogOnLoad)));
    //ONUNLOAD(QUOTE(call FUNC(dialogOnUnload)));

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
                        class BG: GVAR(RscTextBackground) {
                            w = QUOTE(UI_FULL_WIDTH - 2 * UI_PADDING_X);
                            h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);
                        };

                        class PanelLeft: RscControlsGroup {
                            w = QUOTE(8 * UI_GRID_W);
                            h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);

                            class Controls {
                                class BG: RscText {
                                    w = QUOTE(8 * UI_GRID_W);
                                    h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);
                                    colorBackground[] = {1,0,0,1};
                                };
                            };
                        };

                        class PanelMain: RscControlsGroup {
                            x = QUOTE(8 * UI_GRID_W + UI_PADDING_X);
                            w = QUOTE(UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W);
                            h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);

                            class Controls {
                                class BG: RscText {
                                    w = QUOTE(UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W);
                                    h = QUOTE(UI_FULL_HEIGHT - 2 * UI_LINE_HEIGHT - 2 * UI_PADDING_Y);
                                    colorBackground[] = {0,1,0,1};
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
                            idc = IDC_RSCGARAGEDIALOG_STATUSBAR0_TEXT;
                            w = QUOTE(UI_FULL_WIDTH - 4 * UI_GRID_W - UI_PADDING_X);
                            h = QUOTE(UI_LINE_HEIGHT);
                        };

                        class StatusBar1: StatusBar0 {
                            idc = IDC_RSCGARAGEDIALOG_STATUSBAR1_TEXT;
                            fade = 1;
                        };

                        class BtnClose: GVAR(RscButtonDefault) {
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
