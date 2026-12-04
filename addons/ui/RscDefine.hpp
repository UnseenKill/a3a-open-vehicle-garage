#include "\z\a3ovg\addons\ui\ui_define.hpp"

#define UI_FONT_SIZE_NORMAL (UI_GRID_H * 0.8)
#define UI_FULL_WIDTH 2
#define UI_FULL_HEIGHT 1.5
#define UI_GRID_W (0.025 * safeZoneW)
#define UI_GRID_H (0.025 * safeZoneH)
#define UI_LINE_HEIGHT (safeZoneH * 0.03)
#define UI_PADDING_X (8 * pixelW)
#define UI_PADDING_Y (8 * pixelH)

#define FONT_DEFAULT font = "PuristaMedium"
#define FONT_DEFAULT_BOLD font = "PuristaSemibold"

// Color macros to get colors from profileNamespace
#define PRGB(name,alpha) {\
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,R))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,G))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,B))), \
    alpha \
}
#define PRGBA(name) PRGB(name,QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,A))))

#define IDC_RSCGARAGEDIALOG_GROUP_MAIN 12000
#define IDC_RSCGARAGEDIALOG_BTN_CLOSE 12100
#define IDC_RSCGARAGEDIALOG_BTN_SPAWN 12101
#define IDC_RSCGARAGEDIALOG_BTN_LOCK 12102
#define IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR0 12200
#define IDC_RSCGARAGEDIALOG_TEXT_STATUSBAR1 12201
#define IDC_RSCGARAGEDIALOG_LIST_VEHICLES 12300
