#include "\z\a3ovg\addons\ui\ui_define.hpp"

#ifndef __HAS_A3OVG_RSCDEFINE_HPP__
#define __HAS_A3OVG_RSCDEFINE_HPP__

// Forward declarations
#ifndef __A3OVG_IS_3DEN__
    #define FORWARD(x) class x
#else
    #define FORWARD(x) import x
#endif // __A3OVG_IS_3DEN__

#define UI_DIALOG_POS_X -0.5
#define UI_DIALOG_POS_Y -0.25
#define UI_FONT_SIZE_NORMAL (UI_GRID_H * 0.8)
#define UI_FULL_WIDTH 2
#define UI_FULL_HEIGHT 1.5
#define UI_GRID_W (0.025 * safeZoneW)
#define UI_GRID_H (0.025 * safeZoneH)
#define UI_LINE_HEIGHT (safeZoneH * 0.03)
#define UI_PADDING_X (8 * pixelW)
#define UI_PADDING_Y (8 * pixelH)
#define UI_TAB_BUTTONS_MAX 6
#define UI_TABHOSTCTL_WIDTH (UI_FULL_WIDTH - 3 * UI_PADDING_X - 8 * UI_GRID_W)
#define UI_TABHOSTCTL_HEIGHT (UI_FULL_HEIGHT - 3 * UI_LINE_HEIGHT - UI_GRID_H - 3 * UI_PADDING_Y)

#define FONT_NAME_DEFAULT "PuristaMedium"
#define FONT_DEFAULT font = FONT_NAME_DEFAULT
#define FONT_NAME_DEFAULT_BOLD "PuristaSemibold"
#define FONT_DEFAULT_BOLD font = FONT_NAME_DEFAULT_BOLD

// Color macros to get colors from profileNamespace
#define PRGB(name,alpha) {\
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,R))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,G))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,B))), \
    alpha \
}
#define PRGBA(name) PRGB(name,QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,A))))

#define IDC_RSCGARAGEDIALOG_GROUP_TABHOST 12000
#define IDC_RSCGARAGEDIALOG_GROUP_BUTTONS 12001
#define IDC_RSCGARAGEDIALOG_GROUP_MINIBTNHOST 12002
#define IDC_RSCGARAGEDIALOG_GROUP_RESOURCE 12003
#define IDC_RSCGARAGEDIALOG_GROUP_TAB_WAIT 12010
#define IDC_RSCGARAGEDIALOG_BTN_CLOSE 12100
#define IDC_RSCGARAGEDIALOG_BTN_SPAWN 12101
#define IDC_RSCGARAGEDIALOG_BTN_LOCK 12102
#define IDC_RSCGARAGEDIALOG_BTN_MINI_LOCK 12150
#define IDC_RSCGARAGEDIALOG_BTN_MINI_RENAME 12151
#define IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0 12200
#define IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1 12201
#define IDC_RSCGARAGEDIALOG_LIST_VEHICLES 12300
#define IDC_RSCGARAGEDIALOG_LIST_TAB_BUTTONS 12301

#endif // __HAS_A3OVG_RSCDEFINE_HPP__
