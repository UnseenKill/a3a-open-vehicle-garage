// All clients event; when something was added/removed/changed in the garage; params: None
#define A3OVG_EVENT_GARAGE_CHANGED_AFTER QUOTE(TRIPLES(PREFIX,garage,changedAfter))
// Client event; triggered on client machine after garage UI is opened; params: None
#define A3OVG_EVENT_GARAGE_OPEN_AFTER QUOTE(TRIPLES(PREFIX,garage,openAfter))
// Client event; triggered on client machine before garage UI is opened; params: None
#define A3OVG_EVENT_GARAGE_OPEN_BEFORE QUOTE(TRIPLES(PREFIX,garage,openBefore))
// Server local event; during garage singleton initialization; params: None
#define A3OVG_EVENT_GARAGE_INIT_BEFORE QUOTE(TRIPLES(PREFIX,garage,initBefore))
// Server local event; during garage singleton initialization; params: [Garage _garageSingleton]
#define A3OVG_EVENT_GARAGE_INIT_AFTER QUOTE(TRIPLES(PREFIX,garage,initAfter))

// Server local event; params: [String _vehicleUUID]
#define A3OVG_EVENT_VEHICLE_DELETE_AFTER QUOTE(TRIPLES(PREFIX,event,vehicleDeleteAfter))
// Global event; after placing vehicle down; params: [Object _object, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACED_AFTER QUOTE(TRIPLES(PREFIX,event,vehiclePlacedAfter))
// Global event; after creation, before placing vehicle down; params: [Vehicle _vehicle, Object _object, Object _player]
#define A3OVG_EVENT_VEHICLE_PLACED_BEFORE QUOTE(TRIPLES(PREFIX,event,vehiclePlacedBefore))

// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_MINILOCK_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonMiniLockClicked))
// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_MINIRENAME_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonMiniRenameClicked))
// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_MINIREARM_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonMiniRearmClicked))
// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_MINIREPAIR_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonMiniRepairClicked))
// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_MINIREFUEL_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonMiniRefuelClicked))
// Params: [Control _button, Display _display]
#define A3OVG_EVENT_UI_BUTTON_SELECT_CLICKED QUOTE(TRIPLES(PREFIX,event,uiButtonSelectClicked))

// Params: [Control _tabHostCtrl]
#define A3OVG_EVENT_UI_DIALOG_TABCHANGED_AFTER QUOTE(TRIPLES(PREFIX,event,uiDialogTabChangedAfter))
// Params: [Control _tabHostCtrl]
#define A3OVG_EVENT_UI_DIALOG_TABCHANGED_BEFORE QUOTE(TRIPLES(PREFIX,event,uiDialogTabChangedBefore))

// Params: [String _statusText[, Bool _isError[, Number _displayTime]]]
#define A3OVG_EVENT_UI_PUSHSTATUS QUOTE(TRIPLES(PREFIX,event,uiSetStatus))

// Params: [Hashmap _tocData]
#define A3OVG_EVENT_UI_TOCUPDATE QUOTE(TRIPLES(PREFIX,event,uiTOCUpdate))

// Params: [Vehicle _vehicle]
#define A3OVG_EVENT_UI_VEHICLE_DATACHANGED QUOTE(TRIPLES(PREFIX,event,uiVehicleChanged))
// Params: []
#define A3OVG_EVENT_UI_VEHICLE_SELECTIONCHANGED QUOTE(TRIPLES(PREFIX,event,uiVehicleSelectionChanged))
