/* -------------------------------------------
    Event: A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED
        When "Lock" button is clicked

    Parameters:
        0: control - lock button <CONTROL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_BUTTON_LOCK_CLICKED QUOTE(TRIPLES(a3ovg_ui,event,buttonLockClicked))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED
        When "Select" button is clicked

    Parameters:
        0: control - select button <CONTROL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED QUOTE(TRIPLES(a3ovg_ui,event,buttonSelectClicked))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_LOAD
        Triggered when the dialog is loaded.

        Sub-addons should regard this like an onLoad event for their tab host
        controls or the like.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_LOAD QUOTE(TRIPLES(a3ovg_ui,event,dialogLoad))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_UNLOAD
        Triggered when the dialog is unloaded.

        Sub-addons should regard this like an onUnload event for their tab host
        controls or the like.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_UNLOAD QUOTE(TRIPLES(a3ovg_ui,event,dialogUnload))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_DIALOG_UPDATE_UI
        Triggered when dialog UI elements should be updated to reflect whether
        they're locked, available, etc.

    Parameters:
        0: display - The UI dialog display object <DISPLAY>
        1: isLocked - Whether the dialog UI is locked <BOOL>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_DIALOG_UPDATE_UI QUOTE(TRIPLES(a3ovg_ui,event,dialogUpdateUI))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_PUSHSTATUS
        Triggered to push a status message to status bar

    Parameters:
        0: message - Status message <STRING>
        1: isError - (optional) whether the message is an error <BOOL>
        2: duration - (optional) duration to display the message <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_PUSHSTATUS QUOTE(TRIPLES(a3ovg_ui,event,pushStatus))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_RENDER_TAB_BUTTONS
        Rebuild tab buttons toolbox.

    Parameters:
        0: tabIndex - (optional) Index of the first tab to render <NUMBER>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_RENDER_TAB_BUTTONS QUOTE(TRIPLES(a3ovg_ui,event,renderTabButtons))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS
        Triggered at dialog setup.

        Subscribers should add their mini button info to the provided input
        array of the event.

        Mini button info array entries should be of this structure:
            0: buttonIDC - Mini button IDC <NUMBER>
            1: buttonPriority - Button priority (lower to high) <NUMBER>
            2: buttonIcon - Button icon <STRING>
            3: buttonTooltip - Button tooltip <STRING>
            4: buttonCallback - On-click callback <CODE>
            5: onCreateCallback - (optional) Callback to execute when the
                button is created (signature: void callback(control, idc)) <CODE>

    Parameters:
        0: miniButtons - Mini button info array <ARRAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_SETUP_REGISTER_MINI_BUTTONS QUOTE(TRIPLES(a3ovg_ui,event,setupRegisterMiniButtons))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_SETUP_REGISTER_TABS
        Triggered at dialog setup.

        Subscribers should add their tab control info to the provided input
        array of the event.

        Tab control info array entries should be of this structure:
            0: tabIDC - Tab control IDC <NUMBER>
            1: tabPriority - Tab priority (lower to high) <NUMBER>
            2: tabLabel - Tab label <STRING>
            3: tabControlHostClass - Tab control content class <CONTROL>
            4: onCreateCallback - (optional) Callback to execute when the tab
                control is created (signature: void callback(control, idc)) <CODE>

    Parameters:
        0: tabControls - Tab control host info array <ARRAY>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_SETUP_REGISTER_TABS QUOTE(TRIPLES(a3ovg_ui,event,setupRegisterTabs))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_TOCUPDATE
        Triggered when the table of contents (TOC) is updated.

    Parameters:
        0: toc - Updated TOC <HASHMAP>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_TOCUPDATE QUOTE(TRIPLES(a3ovg_ui,event,TOCUpdate))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_VEHICLE_DATACHANGED
        Triggered when vehicle data is remotely updated

    Parameters:
        0: vehicle - Vehicle whose data changed <OBJECT>

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_VEHICLE_DATACHANGED QUOTE(TRIPLES(a3ovg_ui,event,vehicleDataChanged))

/* -------------------------------------------
    Event: A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED
        Triggered when a vehicle is selected from tree view.

    Parameters:
        0: vehicle - (optional) Vehicle to which selection changed <OBJECT>
            will be `nil` if selection removed

    Sender/Receiver:
        Client-Client
------------------------------------------- */
#define A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED QUOTE(TRIPLES(a3ovg_ui,event,vehicleSelectionChanged))
