#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_vehicle_fnc_restoreInventory

Description:
    Restore serialized inventory back to vehicle object

Parameters:
    0: _vehicle - the vehicle object to restore inventory to <OBJECT>
    1: _inventory - the serialized inventory data <HASHMAP>

Optional:

Returns:
    Nothing

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
TRACE_1(QFUNC(restoreInventory),_this);

if !assert(params[
    ["_vehicle", nil, [objNull]],
    ["_inventory", nil, [createHashMap]]
]) exitWith {};
if !assert(!isNull _vehicle) exitWith {};

clearBackpackCargoGlobal _vehicle;
clearWeaponCargoGlobal _vehicle;
clearMagazineCargoGlobal _vehicle;
clearItemCargoGlobal _vehicle;

#define RESTORE_INVENTORY(type,function) if true then {\
    private _keyValues = _inventory get(type); \
    TRACE_1(type,_keyValues); \
    ((_keyValues select 0) createHashMapFromArray (_keyValues select 1)) apply { \
        TRACE_2(QFUNC(restoreInventory_)+type,_x,_y); \
        _vehicle function[_x, _y]; \
    }; \
}

RESTORE_INVENTORY(QUOTE(backpack),addBackpackCargoGlobal);
RESTORE_INVENTORY(QUOTE(items),addItemCargoGlobal);
RESTORE_INVENTORY(QUOTE(magazines),addMagazineCargoGlobal);
#undef RESTORE_INVENTORY

_inventory get "weapons" apply {
    TRACE_1(QFUNC(restoreInventory_weapons),_x);
    _vehicle addWeaponWithAttachmentsCargoGlobal[_x, 1];
};

nil;
