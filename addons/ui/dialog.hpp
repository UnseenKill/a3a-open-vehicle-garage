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

class GVAR(RscTextTitle): RscText {
    sizeEx = QUOTE(UI_GRID_H);
    colorBackground[] = PRGBA(GUI_BCG_RGB);
    FONT_DEFAULT;
};

class GVAR(RscTitleBar): RscText {
    h = QUOTE(lineHeight);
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
            w = 2;
            h = 1.5;

            class Controls {
                class Background: RscText {
                    w = 2;
                    h = 1.5;
                    colorBackground[] = {0,0,0,0.25};
                };

                class TitleControlHost: RscControlsGroup {
                    w = 2;
                    h = QUOTE(lineHeight);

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

                class StatusControlHost: RscControlsGroup {
                    x = 0;
                    y = QUOTE(1.5 - lineHeight);
                    w = 2;
                    h = QUOTE(lineHeight);

                    class Controls {
                        class StatusBar0: GVAR(RscTitleBar) {
                            idc = IDC_RSCGARAGEDIALOG_STATUSBAR0_TEXT;
                            w = QUOTE(2 - 4 * UI_GRID_W - UI_PADDING_X);
                            h = QUOTE(lineHeight);
                        };

                        class StatusBar1: StatusBar0 {
                            idc = IDC_RSCGARAGEDIALOG_STATUSBAR1_TEXT;
                            fade = 1;
                        };

                        class BtnClose: GVAR(RscButtonDefault) {
                            idc = IDC_RSCGARAGEDIALOG_BTN_CLOSE;
                            text = CSTRING(GarageDialog_BtnClose_Label);
                            x = QUOTE(2 - 4 * UI_GRID_W);
                            w = QUOTE(4 * UI_GRID_W);
                            h = QUOTE(lineHeight);
                            action = "closeDialog 0";
                        };
                    };
                };
            };
        };
    };
};
