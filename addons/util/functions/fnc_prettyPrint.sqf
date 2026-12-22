#include "..\script_component.hpp"
/* ----------------------------------------------------------------------------
Function: a3ovg_util_fnc_prettyPrint

Description:
    Print any value or structure in a human readable format

Parameters:
    0: _value - value or structure to print <ANY>

Optional:

Example:
    (begin example)
    [profileNamespace getVariable "someVariable"] call a3ovg_util_fnc_prettyPrint;
    (end example)

Returns:
    <STRING> - Human readable representation of the value or structure

Environment:
    Client/Server, Unscheduled

Author:
    UnseenKill/gor3Splatter
---------------------------------------------------------------------------- */
params["_value",["_indent", 0, [0]]];

#undef IS_SCALAR // CBA thinks a number is scalar enough
#define IS_SCALAR(VAR) ((VAR) isEqualTypeAny[0, "", true])

params["_value",["_indent", 0, [0]]];

private _toStr = switch true do {
    case(isNil "_value"): {
        [[_indent, "nil"]];
    };
    case(IS_SCALAR(_value)): {
        [[_indent, str _value]];
    };
    case(_value isEqualType []): {
        if (_value isEqualTo []) exitWith { [[_indent, "[]"]] };
        if (_value findIf { !IS_SCALAR(_x) } == -1) then {
            [[_indent, str _value]];
        } else {
            private _elements = _value apply { [_x, _indent + 1] call FUNC(prettyPrint) };
            private _result = [];

            _result pushBack[_indent, "["];
            _elements apply { _result pushBack[_x select 0 select 0, (_x select 0 select 1) + ","] };
            private _last = _result select -1;
            _result set[-1, [_last select 0, _last select 1 select[0, count(_last select 1) - 1]]];
            _result pushBack[_indent, "]"];

            _result;
        };
    };
    case(_value isEqualType createHashMap): {
        private _keys = keys _value;
        if (_keys isEqualTo []) exitWith { [[_indent, "createHashMap"]] };
        _keys sort true;
        private _elements = [];
        
        _keys apply {
            private _element = _value get _x;
            if (isNil "_element" || { IS_SCALAR(_element) }) then {
                private _elementStr = if (isNil "_element") then { "nil" } else { str _element };
                _elements pushBack[
                    _indent + 1,
                    format["[""%1"",%2],", _x, _elementStr]
                ];
                continue;
            };

            _elements pushBack [_indent + 1, "["];
            _elements pushBack [_indent + 2, format["""%1"",", _x]];
            _elements append([RETNIL(_element), _indent + 2] call FUNC(prettyPrint));
            _elements pushBack [_indent + 1, "],"];
        };

        private _last = _elements select -1;
        _elements set[-1, [_last select 0, _last select 1 select[0, count(_last select 1) - 1]]];
        [[_indent, "createHashMapFromArray["]] + _elements + [[_indent, "]"]];
    };
    default {
        [_indent, format["/* %1 */", typeName _value]];
    };
};

if (_indent > 0) exitWith { _toStr };

private _prefixes = [""];
for "_i" from 1 to 20 do {
    _prefixes pushBack((_prefixes select -1) + "    ");
};

(_toStr + [[0, ""]]) apply {
    _x params["_indent","_str"];
    (_prefixes select(_indent min 19)) + _str
} joinString endl;
