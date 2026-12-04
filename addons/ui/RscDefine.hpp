#include "\z\a3ovg\addons\ui\ui_define.hpp"
#define UI_GRID_W (0.025 * safezoneW)
#define UI_GRID_H (0.025 * safezoneH)


// Color macros to get colors from profileNamespace
#define PRGB(name,alpha) {\
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,R))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,G))), \
    QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,B))), \
    alpha \
}
#define PRGBA(name) PRGB(name,QUOTE(profileNamespace getVariable QQUOTE(DOUBLES(name,A))))
