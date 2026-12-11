#include "script_component.hpp"

[A3OVG_EVENT_UI_DIALOG_LOAD, LINKFUNC(onDialogLoad)] call CBA_fnc_addEventHandler;
[A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS, LINKFUNC(onEventRegisterMiniButtons)] call EFUNC(ui,subscribeToEvent);
[A3OVG_EVENT_UI_SETUP_REGISTER_TABS, LINKFUNC(registerTabControl)] call CBA_fnc_addEventHandler;

nil;
