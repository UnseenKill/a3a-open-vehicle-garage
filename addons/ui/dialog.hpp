#include "\z\a3ovg\addons\ui\ui_define.hpp"

// Forward declarations
#ifndef __A3OVG_IS_3DEN__
    #define FORWARD(x) class x
#else
    #define FORWARD(x) import x
#endif // __A3OVG_IS_3DEN__

FORWARD(RscActiveText);
FORWARD(RscButton);
FORWARD(RscCheckBox);
FORWARD(RscCombo);
FORWARD(RscControlsGroup);
FORWARD(RscLine);
FORWARD(RscPicture);
FORWARD(RscPictureKeepAspect);
FORWARD(RscProgress);
FORWARD(RscStructuredText);
FORWARD(RscText);
FORWARD(RscTree);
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
    sizeEx = QUOTE(safeZoneH * 0.025);
};

class GVAR(RscButtonDefault): GVAR(RscButton) {
    colorBackground[] = PRGBA(GUI_BCG_RGB);
    colorBackgroundActive[] = PRGBA(GUI_BCG_RGB);
    colorBackgroundDisabled[] = PRGB(GUI_BCG_RGB,0.5);
};

class GVAR(RscControlsGroupNoVScroll): RscControlsGroup {
    class VScrollbar {
        autoScrollEnabled = 0;
    };
};

class GVAR(RscMiniButton): RscActiveText {
    style = ST_PICTURE;

    color[] = {0.6,0.6,0.6,1};
    colorActive[] = {1,1,1,1};
    colorBackground[] = {0,0,1,0.75};

    x = QUOTE(pixelW * 4);
    y = QUOTE(pixelH * 4);
    w = QUOTE(pixelW * 48);
    h = QUOTE(pixelH * 48);
};

class GVAR(RscProgress): RscProgress {
    colorBar[] = PRGB(GUI_BCG_RGB,0.75);
    colorFrame[] = {1,1,1,1};
    onLoad = "(_this # 0) progressSetPosition 0";
};

class GVAR(RscTabButton): GVAR(RscButton) {
    y = 0;
    w = QUOTE(safeZoneW * 0.1);
    h = QUOTE(lineHeight);
};

class GVAR(RscText) : RscText {
    x = 0;
    y = 0;
    h = QUOTE(lineHeight);
    w = 0;
    sizeEx = QUOTE(safeZoneH * 0.02);
};

class GVAR(RscTextBackground) : GVAR(RscText) {
    colorBackground[] = {0,0,0,0.25};
};

class GVAR(RscTextTitle) : GVAR(RscText) {
    colorBackground[] = PRGBA(GUI_BCG_RGB);
};

class GVAR(RscTitleBar) : RscText {
    y = QUOTE(safeZoneY + 0.1 * safeZoneH);
    h = QUOTE(safeZoneH * 0.03);
    w = QUOTE(safeZoneW * 0.4);
    sizeEx = QUOTE(safeZoneH * 0.025);
    colorBackground[] = PRGBA(GUI_BCG_RGB);
};

class GVAR(Dialog) {
    idd = IDD_GARAGE_DIALOG;
    movingEnable = 1;

    ONLOAD(QUOTE(call FUNC(dialogOnLoad)));
    ONUNLOAD(QUOTE(call FUNC(dialogOnUnload)));

    class Controls {
        class Title: GVAR(RscTitleBar) {
            text = CSTRING(GarageDialog_TitleMain_Label);
            x = QUOTE(safeZoneX + safeZoneW * 0.1);
            moving = 1;
        };

        class Branding: GVAR(RscTitleBar) {
            text = CSTRING(GarageDialog_TitlePoweredBy_Label);
            x = QUOTE(safeZoneX + safeZoneW * 0.5);
            style = QUOTE(ST_RIGHT);
            moving = 1;
        };

        class Main: RscControlsGroup {
            idc = IDC_RSCGARAGEDIALOG_GROUP_MAIN;
            x = QUOTE(safeZoneX + safeZoneW * 0.1);
            y = QUOTE(safeZoneY + safeZoneH * 0.13 + pixelH * 8);
            w = QUOTE(safeZoneW * 0.8);
            h = QUOTE(safeZoneH * 0.75);

            class Controls {
                class Background: GVAR(RscTextBackground) {
                    w = QUOTE(safeZoneW * 0.8);
                    h = QUOTE(safeZoneH * 0.75);
                };

                class PanelLeft: GVAR(RscControlsGroupNoVScroll) {
                    x = QUOTE(pixelW * 8);
                    y = QUOTE(pixelH * 8);
                    w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                    h = QUOTE(safeZoneH * 0.75 - pixelH * 16);

                    class Controls {
                        class PanelTitle: GVAR(RscTextTitle) {
                            text = CSTRING(GarageDialog_PanelLeftTitle_Label);
                            x = 0;
                            y = 0;
                            w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                        };

                        class MiniButtons: RscControlsGroup {
                            idc = IDC_RSCGARAGEDIALOG_GROUP_MINIBTNHOST;
                            x = 0;
                            y = QUOTE(lineHeight + pixelH * 8);
                            w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                            h = QUOTE(pixelH * 64);

                            class Controls {
                                class BG: RscText {
                                    w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                                    h = QUOTE(pixelH * 64);
                                    colorBackground[] = {0,0,0,0.4};
                                };

                                class ButtonShortLock: GVAR(RscMiniButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_MINI_LOCK;

                                    tooltip = CSTRING(GarageDialog_BtnLock_Label);
                                    text = "\A3\Ui_f\data\GUI\Rsc\RscDisplayDynamicGroups\Lock.paa";
                                    x = QUOTE(safeZoneW * 0.2 - pixelW * 80);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED;
                                };

                                class ButtonShortRename: GVAR(RscMiniButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_MINI_RENAME;

                                    tooltip = CSTRING(GarageDialog_BtnMiniRename_Label);
                                    text = "\z\a3ovg\addons\ui\icons\action-edit.paa";
                                    x = QUOTE(safeZoneW * 0.2 - pixelW * 128);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINIRENAME_CLICKED;
                                };

                                class ButtonShortRearm: GVAR(RscMiniButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_MINI_REARM;

                                    tooltip = CSTRING(GarageDialog_BtnMiniRearm_Label);
                                    text = "\A3\Ui_F\data\IGUI\Cfg\Actions\reammo_ca.paa";
                                    x = QUOTE(safeZoneW * 0.2 - pixelW * 172);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINIREARM_CLICKED;
                                    
                                    class GVAR(controlVariables) {
                                        GVAR(resupplyType) = A3OVG_RESUPPLY_AMMO;
                                    };
                                };

                                class ButtonShortRepair: GVAR(RscMiniButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_MINI_REPAIR;

                                    tooltip = CSTRING(GarageDialog_BtnMiniRepair_Label);
                                    text = "\A3\Ui_F\data\IGUI\Cfg\Actions\repair_ca.paa";
                                    x = QUOTE(safeZoneW * 0.2 - pixelW * 220);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINIREPAIR_CLICKED;
                                    
                                    class GVAR(controlVariables) {
                                        GVAR(resupplyType) = A3OVG_RESUPPLY_REPAIR;
                                    };
                                };

                                class ButtonShortRefuel: GVAR(RscMiniButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_MINI_REFUEL;

                                    tooltip = CSTRING(GarageDialog_BtnMiniRefuel_Label);
                                    text = "\A3\Ui_F\data\IGUI\Cfg\Actions\refuel_ca.paa";
                                    x = QUOTE(safeZoneW * 0.2 - pixelW * 268);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINIREFUEL_CLICKED;

                                    class GVAR(controlVariables) {
                                        GVAR(resupplyType) = A3OVG_RESUPPLY_FUEL;
                                    };
                                };
                            };
                        };

                        class VehicleList: RscTree {
                            idc = IDC_RSCGARAGEDIALOG_LIST_VEHICLES;
                            x = 0;
                            y = QUOTE(lineHeight + pixelH * 80);
                            w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                            h = QUOTE(safeZoneH * 0.75 - lineHeight * 2 - pixelH * 104);
                            colorBackground[] = {0,0,0,0.4};
                            ONLOAD(QUOTE(call FUNC(dialogTreeOnLoad)));
                        };

                        class Buttons: RscControlsGroup {
                            idc = IDC_RSCGARAGEDIALOG_GROUP_BUTTONSHOST;
                            x = 0;
                            y = QUOTE(safeZoneH * 0.75 - pixelH * 24 - lineHeight);
                            w = QUOTE(safeZoneW * 0.2 - pixelW * 16);
                            h = QUOTE(pixelH * 8 + lineHeight);

                            class Controls {
                                class ButtonSpawn: RscButton {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_SPAWN;
                                    text = CSTRING(GarageDialog_BtnSpawn_Label);
                                    x = 0;
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE((safeZoneW * 0.2 - pixelW * 16) / 2 - pixelW * 4);
                                    h = QUOTE(lineHeight);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED;
                                };

                                class ButtonLock: RscButton {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_LOCK;
                                    text = CSTRING(GarageDialog_BtnLock_Label);
                                    tooltip = CSTRING(GarageDialog_BtnLock_Tooltip);
                                    x = QUOTE((safeZoneW * 0.2 - pixelW * 16) / 2 + pixelW * 4);
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE((safeZoneW * 0.2 - pixelW * 16) / 2 - pixelW * 4);
                                    h = QUOTE(lineHeight);

                                    GVAR(buttonClickEvent) = A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED;
                                };
                            };
                        };
                    };
                };

                class PanelMain: GVAR(RscControlsGroupNoVScroll) {
                    x = QUOTE(safeZoneW * 0.2);
                    y = QUOTE(pixelH * 8);
                    w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                    h = QUOTE(safeZoneH * 0.75 - pixelH * 16);

                    class Controls {
                        class TabButtonBar: RscControlsGroup {
                            idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_BUTTONSHOST;
                            x = 0;
                            y = 0;
                            w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                            h = QUOTE(lineHeight);

                            class Controls {
                                class ButtonOverview: GVAR(RscTabButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_OVERVIEW;
                                    text = CSTRING(GarageDialog_BtnTabOverview_Label);
                                    ONLOAD(QUOTE((_this select 0) setVariable[ARR_2(QQGVAR(idcTabHostCtrl),IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW)]));
                                    x = 0;
                                };

                                class ButtonCustomize: GVAR(RscTabButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_CUSTOMIZE;
                                    text = CSTRING(GarageDialog_BtnTabCustomize_Label);
                                    ONLOAD(QUOTE((_this select 0) setVariable[ARR_2(QQGVAR(idcTabHostCtrl),IDC_RSCGARAGEDIALOG_GROUP_TAB_CUSTOMIZE)]));
                                    x = QUOTE(safeZoneW * 0.1 + pixelW * 8);
                                };

                                class ButtonPylons: GVAR(RscTabButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_PYLONS;
                                    text = CSTRING(GarageDialog_BtnTabPylons_Label);
                                    ONLOAD(QUOTE((_this select 0) setVariable[ARR_2(QQGVAR(idcTabHostCtrl),IDC_RSCGARAGEDIALOG_GROUP_TAB_PYLONS)]));
                                    x = QUOTE(safeZoneW * 0.2 + pixelW * 16);
                                };
#ifdef __A3OVG_UI_DEBUG_ACTION__
                                class ButtonDebugAction: GVAR(RscTabButton) {
                                    idc = IDC_RSCGARAGEDIALOG_BTN_TAB_DEBUGACTION;
                                    text = CSTRING(GarageDialog_BtnTabDebugAction_Label);
                                    x = QUOTE(safeZoneW * 0.5 - pixelW * 8);
                                    // action function should be provided by script.sqf
                                    action = QUOTE([] call compile preprocessFileLineNumbers QQUOTE(3den_ui_debug_action.sqf));
                                };
#endif // __A3OVG_UI_DEBUG_ACTION__
                            };
                        };

                        class TabHost: RscControlsGroup {
                            idc = IDC_RSCGARAGEDIALOG_GROUP_TABHOST;
                            x = 0;
                            y = QUOTE(lineHeight + pixelH * 8);
                            w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                            h = QUOTE(safeZoneH * 0.75 - pixelH * 32 - lineHeight * 2);

                            class Controls {
                                class Background: GVAR(RscTextBackground) {
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                                    h = QUOTE(safeZoneH * 0.75 - pixelH * 32 - lineHeight * 2);
                                    colorBackground[] = {0.475, 0.522, 0.506, 1};
                                };

                                class TabWait: RscControlsGroup {
                                    idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT;
                                    fade = 1;
                                    x = QUOTE(pixelW * 8);
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                    h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2);

                                    ONLOAD(QUOTE((_this select 0) setVariable[ARR_2(QQGVAR(isMainTabhost),true)]));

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

                                class TabOverview: RscControlsGroup {
                                    idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW;
                                    fade = 1;
                                    x = QUOTE(pixelW * 8);
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                    h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2);

                                    ONLOAD(QUOTE([ARR_2(_this select 0,{call FUNC(dialogTabOverviewOnLoad)})] call FUNC(dialogRegisterTabHostCtrl)));

                                    class Controls {
                                        class VehiclePicture: RscPictureKeepAspect {
                                            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_OVERVIEW_VEHICLE;
                                            text = "\A3\Soft_F\MRAP_01\Data\UI\MRAP_01_hmg_F_ca.paa";
                                            x = QUOTE(safeZoneW * 0.6 - pixelW * 24 - lineHeight * 3);
                                            y = 0;
                                            w = QUOTE(lineHeight * 3);
                                            h = QUOTE(lineHeight * 3);
                                        };

                                        class VehicleName: RscStructuredText {
                                            idc = IDC_RSCGARAGEDIALOG_TEXT_TAB_OVERVIEW_VEHICLENAME;
                                            text = "Hunter HMG";
                                            x = 0;
                                            y = 0;
                                            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                            h = QUOTE(lineHeight * 1.5);
                                            sizeEx = QUOTE(safeZoneH * 0.04);
                                        };

                                        class VehicleAuthor: RscStructuredText {
                                            idc = IDC_RSCGARAGEDIALOG_TEXT_TAB_OVERVIEW_VEHICLEAUTHOR;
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
                                            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_OVERVIEW_VEHICLEEDITORPREVIEW;
                                            text = "\A3\EditorPreviews_F\Data\CfgVehicles\B_MRAP_01_hmg_F.jpg";
                                            x = QUOTE(safeZoneW * 0.42 - pixelW * 24);
                                            y = QUOTE(3 * lineHeight + pixelH * 8);
                                            w = QUOTE(safeZoneW * 0.18);
                                            h = QUOTE(safeZoneH * 0.18);
                                        };

                                        class VehicleDynamicText: RscControlsGroup {
                                            idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_OVERVIEW_VEHICLEDYNAMICTEXTHOST;
                                            x = 0;
                                            y = QUOTE(6 * lineHeight);
                                            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                            h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 8);
                                            sizeEx = QUOTE(safeZoneH * 0.02);
                                        };
                                    };
                                };

                                class TabCustomize: RscControlsGroup {
                                    idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_CUSTOMIZE;
                                    fade = 1;
                                    x = QUOTE(pixelW * 8);
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                    h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2);

                                    ONLOAD(QUOTE([ARR_2(_this select 0,{call FUNC(dialogTabCustomizeOnLoad)})] call FUNC(dialogRegisterTabHostCtrl)));

                                    class Controls {
                                        class PipDisabledHint: RscText {
                                            idc = IDC_RSCGARAGEDIALOG_TEXT_TAB_PREVIEW_PIPDISABLED;
                                            style = QUOTE(ST_MULTI + ST_CENTER);
                                            text = CSTRING(GarageDialog_TabCustomize_PipDisabledHint_Label);
                                            x = 0;
                                            y = 0;
                                            w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                            h = QUOTE(safeZoneH * 0.75 - pixelH * 40 - 8 * lineHeight);
                                            sizeEx = QUOTE(safeZoneH * 0.025);
                                            colorBackground[] = {0,0,0,1};
                                            colorText[] = {1,1,1,1};
                                        };

                                        class CamPlaceholder: RscPicture {
                                            idc = IDC_RSCGARAGEDIALOG_PIC_TAB_PREVIEW_PIP;
                                            w = QUOTE(safeZoneW * 0.5 - pixelW * 24);
                                            h = QUOTE(safeZoneH * 0.75 - pixelH * 40 - 8 * lineHeight);
                                            text = "#(rgb,8,8,3)color(0,0,0,1)";
                                        };
                                    };
                                };

                                class TabPylons: RscControlsGroup {
                                    idc = IDC_RSCGARAGEDIALOG_GROUP_TAB_PYLONS;
                                    fade = 1;
                                    x = QUOTE(pixelW * 8);
                                    y = QUOTE(pixelH * 8);
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 24);
                                    h = QUOTE(safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2);

                                    ONLOAD(QUOTE([ARR_2(_this select 0,{call FUNC(dialogTabPylonsOnLoad)})] call FUNC(dialogRegisterTabHostCtrl)));

                                    class Controls {
                                        /*class BG: ctrlStaticBackground {
                                            x = ((safeZoneW * 0.6 - pixelW * 24) - (125 * pixelW * pixelGrid * 0.75)) / 2;
                                            y = ((safeZoneH * 0.75 - pixelH * 48 - lineHeight * 2) - (90 * pixelW * pixelGrid * 0.75)) / 2;
                                            w = 125 * pixelW * pixelGrid * 0.75;
                                            h = 90 * pixelW * pixelGrid * 0.75;
                                            colorBackground[] = {0,1,0,0.5};
                                        };*/

                                        class PresetsLabel: GVAR(RscText) {
                                            text = CSTRING(GarageDialog_TabPylons_Presets_Label);
                                            x = 0;
                                            y = 0;
                                            w = QUOTE(safeZoneW * 0.1);
                                        };

                                        class PresetsCombo: RscCombo {
                                            idc = IDC_RSCGARAGEDIALOG_COMBO_TAB_PYLONS_PRESETS;
                                            x = QUOTE(safeZoneW * 0.1 + pixelW * 8);
                                            y = 0;
                                            w = QUOTE(safeZoneW * 0.1);
                                            h = QUOTE(lineHeight);
                                        };

                                        class MirrorLabel: GVAR(RscText) {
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
                            };
                        };

                        class ResupplyGauges: RscControlsGroup {
                            x = 0;
                            y = QUOTE(safeZoneH * 0.75 - pixelH * 16 - lineHeight);
                            w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                            h = QUOTE(lineHeight);

                            class Controls {
                                class BG: GVAR(RscTextBackground) {
                                    w = QUOTE(safeZoneW * 0.6 - pixelW * 8);
                                    h = QUOTE(lineHeight);
                                    colorBackground[] = {0,0,0,1};
                                };

                                class Label: GVAR(RscText) {
                                    idc = IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_LABEL;
                                    text = CSTRING(GarageDialog_Resupply_Label_Gauges);
                                    x = 0;
                                    y = 0;
                                    w = QUOTE(safeZoneW * 0.1);
                                };

                                class FuelGauge: GVAR(RscProgress) {
                                    idc = IDC_RSCGARAGEDIALOG_PROGRESS_FUEL;
                                    x = QUOTE(safeZoneW * 0.1 + pixelW * 8);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                };

                                class FuelGaugeLabel: GVAR(RscText) {
                                    idc = IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_FUEL;
                                    text = CSTRING(GarageDialog_Resupply_Label_Fuel);
                                    x = QUOTE(safeZoneW * 0.1 + pixelW * 8);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                    style = ST_CENTER;
                                };

                                class AmmoGauge: GVAR(RscProgress) {
                                    idc = IDC_RSCGARAGEDIALOG_PROGRESS_AMMO;
                                    x = QUOTE(safeZoneW * 0.2 + pixelW * 16);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                };

                                class AmmoGaugeLabel: GVAR(RscText) {
                                    idc = IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_AMMO;
                                    text = CSTRING(GarageDialog_Resupply_Label_Ammo);
                                    x = QUOTE(safeZoneW * 0.2 + pixelW * 16);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                    style = ST_CENTER;
                                };

                                class RepairGauge: GVAR(RscProgress) {
                                    idc = IDC_RSCGARAGEDIALOG_PROGRESS_REPAIR;
                                    x = QUOTE(safeZoneW * 0.3 + pixelW * 24);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                };

                                class RepairGaugeLabel: GVAR(RscText) {
                                    idc = IDC_RSCGARAGEDIALOG_TEXT_RESUPPLY_REPAIR;
                                    text = CSTRING(GarageDialog_Resupply_Label_Repair);
                                    x = QUOTE(safeZoneW * 0.3 + pixelW * 24);
                                    y = QUOTE(pixelH * 4);
                                    w = QUOTE(safeZoneW * 0.1);
                                    h = QUOTE(lineHeight - pixelH * 8);
                                    style = ST_CENTER;
                                };
                            };
                        };
                    };
                };
            };
        };

        class StatusControlHost: RscControlsGroup {
            x = QUOTE(safeZoneX + safeZoneW * 0.1);
            y = QUOTE(safeZoneY + safeZoneH * 0.88 + pixelH * 16);
            w = QUOTE(safeZoneW * 0.725);
            h = QUOTE(lineHeight);

            class Controls {
                class Background: GVAR(RscTextTitle) {
                    w = QUOTE(safeZoneW * 0.725);
                    h = QUOTE(lineHeight);
                };

                class StatusBar0: GVAR(RscTextTitle) {
                    idc = IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0;
                    w = QUOTE(safeZoneW * 0.725);
                    h = QUOTE(lineHeight);
                };

                class StatusBar1: GVAR(RscTextTitle) {
                    fade = 1;
                    idc = IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1;
                    w = QUOTE(safeZoneW * 0.725);
                    h = QUOTE(lineHeight);
                };
            };
        };

        class BtnClose: GVAR(RscButtonDefault) {
            idc = IDC_RSCGARAGEDIALOG_BTN_CLOSE;
            text = CSTRING(GarageDialog_BtnClose_Label);
            x = QUOTE(safeZoneX + safeZoneW * 0.825 + pixelW * 8);
            y = QUOTE(safeZoneY + safeZoneH * 0.88 + pixelH * 16);
            w = QUOTE(safeZoneW * 0.075 - pixelW * 8);
            h = QUOTE(lineHeight);
            action = "closeDialog 0";
        };
    };
};
