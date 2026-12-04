/* -------------------------------------------
    Event: A3OVG_UI_EVENT_SETUP_REGISTER_TABS
        Triggered at dialog setup.

        Subscribers should add their tab control info to the provided input
        array of the event.

        Tab control info array entries should be of this structure:
            0: tabIDC - Tab control IDC <NUMBER>
            1: tabPriority - Tab priority (lower to high) <NUMBER>
            2: tabLabel - Tab label <STRING>
            3: tabControlHostClass - Tab control content class <CONTROL>

    Parameters:
        0: tabControls - Tab control host info array <ARRAY>

    Broadcast:
        No

    Sent by:
        Client
    
    Recipients:
        Client
------------------------------------------- */
#define A3OVG_UI_EVENT_SETUP_REGISTER_TABS QUOTE(TRIPLES(a3ovg_ui,event,setupRegisterTabs))
