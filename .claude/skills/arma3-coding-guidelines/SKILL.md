---
name: arma3-coding-guidelines
description: Coding guidelines for Arma 3 SQF scripting
---

# Coding guidelines

> The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD",
> "SHOULD NOT", "RECOMMENDED",  "MAY", and "OPTIONAL" in this document are to 
> be interpreted as described in [RFC 2119][rfc2119].

## Mission statement

Our coding guidelines aim to improve code readability, maintainability, and
consistency across the A3AU project. By following these standards, we ensure
that all developers can quickly understand and modify code with minimal
friction.

## Scope

Guidelines set forth below MUST be adhered to when introducing new code into
the project's codebase. They SHOULD be followed when modifying existing code
while taking care not to produce massively refactored PRs.

# File formatting

## Spaces

Code modifications MUST NOT introduce whitespace-only changes. This includes
empty indented lines as well as trailing whitespace. One MAY use IDE plugins
like [EditorConfig][editor-config] to assist observing this stipulation.

## Indentation

Indentation MUST consist of four spaces.

## Line width

The times of fixed-with 80 column terminals are over. A line of code, however,
SHOULD still NOT exceed an 80 character soft-limit and SHALL NOT exceed a 
hard-limit of 120 characters. This will ensure readability of code without
having to drag a horizontal scrollbar.

If you're already reaching the soft-limit by typing a few statements, the
function you're writing is probably to deeply nested and should be refactored.

# Naming conventions

## Private variable names

Storage space is cheap. Variable names MUST NOT be abbreviated; that just
obfuscates code making it harder to read.

> **Do:** write `_vehicle` or `_velocity`
>
> **Don't:** write `_veh` or `_vel`

Commonly used for-loop variables like `_n`, `_i` or the like are exempt and MAY
be used.

## Global variable names

All global variables MUST be declared using the appropriate `GVAR` macros.
Existing global variables MUST NOT be renamed if the renaming breaks backwards
compatibility, since most of them become part of a save. If they're not, they
MAY be renamed.

> **Do:**
> ```sqf
> GVAR(templatesLoaded) = false;
> ```
>
> **Don't:**
> ```sqf
> templatesLoaded = false;
> ```

## Properties names

Properties stored in objects MUST be tagged with the corresponding `QGVAR`
family macros. One can set a player variable to `busy`, but so can other mods.
They probably won't use `A3A_core_busy`, though.

> **Do:**
> ```sqf
> player setVariable[QGVAR(busy), true];
> ```
>
> **Don't:**
> ```sqf
> player setVariable["busy", true];
> ```

## Prefixes and addons

The `PREFIX` of the project is synonymous to `A3A`. It is declared in the
project's `script_mod.hpp` and MUST NOT be changed or overridden.

Addons MAY be added when they introduce completely new and isolated
functionality. They MUST NOT be introduced to augment an existing addon's
functionality.

# Functions

Functions SHALL be created in an addon's `functions\` subdirectory, named
`fn_functionName.sqf`. They SHOULD NOT deviate from this stipulation unless
there are reasonable factors for it; e.g. code donated to the project to keep
updating said donations hassle-free.

Functions SHOULD be indexed via the `PREP(functionName)` macro in an appropriate
`XEH_PREP.hpp` "header" file during pre-init phase. This allows for CBA function
caching which drastically improves load times.

Functions SHOULD NOT be declared in `CfgFunctions` and made global unless they
have a "public" usage; i.e. MAY be called by third-party addons and have been
expressly written for this reason and declared "public".

## Includes

Every function MUST include their addon's `script_component.hpp` file on the
first line to ensure each function starts off in a uniform way and above and
following obligations regarding the use of e.g. `GVAR` macros are even possible.

## Headers

Every function MUST declare its purpose in a header following the obligatory
`#include` set forth above.

The headers MUST follow this format:

```sqf
/* ----------------------------------------------------------------------------
Function: PREFIX_fnc_name

Description:
    Describe function

Parameters:
    0: _firstArgument - The function's first argument <STRING>
    1: _objectOrClassName - The vehicle object or its classname <OBJECT,STRING>

Optional:
    2: _bailOnError - Whether to throw exceptions <BOOL> (default: false)
    3: _anotherLongerOptionalVariableWhoseDescriptionWouldBreakTheLineLimit -
        Indent line limit breaking descriptions by an additional four spaces.

Example:
    (begin example)
    ["param1", "param2"] call PREFIX_fnc_name;
    (end example)

Returns:
    Return description <TYPE>

Environment:
    Client/Server, Unscheduled/Scheduled

Author:
    [Name of Author(s)]
---------------------------------------------------------------------------- */
```

1. The function description MUST NOT follow the nukazoid documenting pattern:
    > _"`A3A_fnc_nukazoidManager` is a manager function that manages nukazoids"_.
2. Each argument's type MUST be declared in angled brackets and their type
UPPERCASED.
3. The following types MUST be used to identify an argument's type only:
`OBJECT`, `NUMBER`, `STRING`, `BOOL`, `ARRAY`, `CONTROL`, `DISPLAY`, `CONFIG`,
`CODE`, `ANY`, `SIDE`, `GROUP`, `HASHMAP`.
4. If an argument can have multiple types, comma separate them.
5. An example MUST exist for "public" (i.e. `CfgFunctions` declared) functions
and functions intended for wider use in the project; they MAY be omitted for
event handlers etc.
6. The environment in which a function is expected to run in, MUST be broken
down in a comma separated list of its scope ("Client", or "Server", or 
"Client/Server" for scope-agnostic functions) and the environment
("Unscheduled", i.e.: no `sleep`; "Scheduled", suspension allowed).

## Parameter selection

Functions MUST extract their parameters using [`params`][biki-params].

> **Do:**
> ```sqf
> params[
>    ["_var1", nil, [objNull]],
>    ["_var2", nil, [""]]
> ];
> ```
>
> **Don't:**
> ```sqf
> // Ugh
> private _var1 = _this select 0;
> private _var2 = _this select 1;
> // Nooooooo, god, noooooo
> _target = [_this, 0, objNull, [objNull,[]], [2,3]] call BIS_fnc_param;
> ```

## Parameter validation

A function MUST validate its parameters.

One SHOULD make use of the [`assert`][biki-assert] engine function.

```sqf
// Validate mandatory parameters:
if !assert(params[
    ["_firstArgument", nil, [""]],
    ["_objectOrClassName", nil, ["", objNull]]
]) exitWith {};

// Now validate optional parameter(s) with default-value fallback:
private _bailOnError = param[2, false, [true]];
```

This example validates the previous chapter's function's arguments.

Mandatory arguments MUST pass validation (WITHOUT falling back to default
values; note the `nil`) and MUST immediately exit if validation fails. Since
we're using [`assert`][biki-assert] here, there's no need for an additional
`diag_log` that states the obvious; `assert` will leave a message in the RPTs
if it fails.

To debug validation failure, you SHOULD prefix the parameter validation with a
trace:

```sqf
TRACE_1(QFUNC(mySpeshialFunc),_this);

// Now the parameter validation
if !assert(params[
    /* ... */
]) exitWith {};
```

This will make it possible to see the function's original arguments and why they
may have failed validation.

You MUST NOT use parameter tracing for conditional callbacks that are called
once every frame; e.g. the condition argument to [`addAction`][biki-addAction]
MUST NOT have a parameter trace.

> [!NOTE]
> When asserting the return value of [`params`][biki-params], you cannot make
> use of optional parameters. Assigning a default value will not work; thus,
> the second element in a parameter array MUST be `nil`.

## Parameter obligation

Functions taking optional parameters MUST extract those using
[`param`][biki-param].

> **Do:**
> ```sqf
> // Obligatory parameters
> if !assert(params[
>    ["_var1", nil, [objNull]],
>    ["_var2", nil, [""]]
> ]) exitWith {};
>
> // Third parameter is _optional_
> private _var3 = param[2, nil, [true]];
> ```
>
> **Don't:**
> ```sqf
> private _var3 = if (count _this > 2) then { _this select 2 } else { true };
> ```

# Code conventions

## 1. KISS

Keep it simple, stupid.

Code functions best when it's concise and free of unnecessary complexity. The
latter includes scope nesting which SHOULD NOT exceed more than two levels or
function blocks equal the length of Shakespeare's Hamlet.

## 2. DRY

Don't repeat yourself.

If an encapsulated piece of code looks good for reuse, one MUST NOT simply copy
and paste it where it's needed next. This introduces additional maintenance of
the codebase. Instead, one MUST refactor the reusable piece into a function to
be used where it came from and where it's also supposed to be used next.

## 3. Don't use `forEach` if you don't need `_foreachIndex`

> **Do:**
> ```sqf
> _someArray apply {
>     /* do array item stuff on _x */
> };
> ```
>
> **Don't:**
> ```sqf
> /* line 10 */ {
> /* line 11 */     if (_x isEqualType objNull) then {
> /* line 12 */         deleteVehicle _x;
> /* line 13 */     };
>       /* ---- a lot more code to follow ---- */
> /* line 98 */     _cleanUp pushBack _x;
> /* line 99 */ } forEach GVAR(objectCollection);
> ```

Since our natural reading direction is top-to-bottom, it'd be nice to know what
`_x` is referring to here without having to scroll down a few pages, finding the
matching curly brace and identifying the appropriate `forEach` directive and
what it iterates through.

## 4. Network traffic

One MUST always take into consideration the effect on network traffic imposed by
e.g. indifferently setting a variable to global when its use is strictly local.

> **Do:**
> ```sqf
> player setVariable[QGVAR(onlyClientNeedsToKnow), "this"];
> ```
>
> **Don't:**
> ```sqf
> // Third parameter propagates variable to server and all clients
> player setVariable[QGVAR(nowEverybodyKnows), "siht", true];
> ```

The same goes for engine functions that propagate changes immediately and have
a syntactical `Local` variant:

> **Do:**
> ```sqf
> private _areaMarker = createMarkerLocal["LootHeliAreaGlobalMarker", _positionDestination];
> _areaMarker setMarkerShapeLocal "ELLIPSE";
> _areaMarker setMarkerSizeLocal [250,250];
> _areaMarker setMarkerTypeLocal "hd_warning";
> _areaMarker setMarkerColorLocal "colorCivilian";
> _areaMarker setMarkerBrush "Grid"; // Last non-local call propagates all prior marker changes
> //  IF THAT'S EVEN WHAT YOU WANT
> ```
>
> **Don't:**
> ```sqf
> private _areaMarker = createMarkerLocal["LootHeliAreaGlobalMarker", _positionDestination];
> _areaMarker setMarkerShape "ELLIPSE";       // marker no longer local; propagates to server+clients
> _areaMarker setMarkerSize [250,250];        // again. full sync of all marker properties.
> _areaMarker setMarkerType "hd_warning";     // again.
> _areaMarker setMarkerColor "colorCivilian"; // you get the idea.
> _areaMarker setMarkerBrush "Grid";
> ```

## 5. Macros definitions

Macros defined to "mimic" a function call MUST NOT make use of code separator 
tokens (i.e. a _semicolon_).

> **Do:**
> ```sqf
> #define COLOR_MARKER(markerName, markerColor) (markerName) setMarkerColor (markerColor)
> ```
>
> **Don't:**
> ```sqf
> #define COLOR_MARKER(markerName, markerColor) (markerName) setMarkerColor (markerColor);
> ```

The difference is subtle and doesn't even affect SQF syntax as much as it would
other languages but it allows for `COLOR_MARKER(...)` invocations in the middle
of code without requiring a semicolon, which ultimately just looks _wrong._

## 6. Macros definitions (cont'd)

Arguments passed to macros MUST be enclosed in parentheses when using them in
the macro definition body.

> **Do:**
> ```sqf
> #define GETVAR(object, variableName) (object) getVariable (variableName)
> ```
>
> **Don't:**
> ```sqf
> #define GETVAR(object, variableName) object getVariable variableName
> ```

Eventually, somebody will call your macro with arguments like so:

```sqf
private _prefix = "some prefix";
private _value = GETVAR(player,_prefix + "_value");

// This is what the compiler sees after preprocessor is done substituting the macro,
// leading to unintended results due to not including a macro's arguments in parens.
private _value = player getVariable _prefix + "_value";
```

## 7. Macro invocation

In macro invocations, macro arguments SHOULD NOT be padded with whitespace.

```sqf
#define Introduction(var1, var2) QUOTE(ARR_2(var1,meet var2))
private _greeting = HELLO(Jim, Bob); // Produces "Jim, meet  Bob"
```

Notice the unintended additional space before Bob which the preprocessor
indifferently injects into the greeting.

> **Do:**
> ```sqf
> Info_2("Setting up player %1 with UID %2",player,getPlayerUID player);
> ```
>
> **Don't:**
> ```sqf
> Info_2("Setting up player %1 with UID %2", player, getPlayerUID player);
> ```

## 8. One-liners

One-liners SHOULD NOT be used. They MUST NOT be used if they encapsulate more
than one statement.

> **Do:**
> ```sqf
> if (_rearming) exitWith {
>     if (_inPlayerGroup) then {
>         _unit groupChat localize "STR_chats_autoloot_rearm_in_progress";
>         _unit setVariable ["rearming",false];
>     };
> };
> ```
>
> **Don't:**
> ```sqf
> if (_rearming) exitWith {if (_inPlayerGroup) then {_unit groupChat localize "STR_chats_autoloot_rearm_in_progress"; _unit setVariable ["rearming",false]}};
> ```
>
> **Do if you have to:**
> ```sqf
> if (_condition) exitWith { Warning("Something went wrong.") };
> ```

## 9. Config before hard-code

Data that can be classified as some form of configuration SHOULD reside in a
config class, not in SQF code.

> **Do:**
>
> In an include to `script_component.hpp`:
> ```sqf
> class PREFIX {
>     class ADDON {
>         class ListOfUndercoverVehicles {
>             // Sholef is now a recognized undercover vehicle :-P
>             class B_MBT_01_arty_F;
>         };
>     };
> };
> ```
>
> **Don't:**
> ```sqf
> private _myTotallyLocalAndUnmodifiableArrayOfUndercoverVehicleNames = [
>     "B_MBT_01_arty_F"
> ];    
> ```

(Also, this humble author stipulates easy readability of classes despite the K&R formatting.)

## 10. Arbitrary limits

Arbitrary limits or values MUST be avoided. Global variables MUST be
introduced capturing those limitations for easier maintenance should their
values ever needed to be adjusted or introduced as parameters.

> **Do:**
>
> In `A3A/addons/core/functions/init/varsHardcoded.hpp`:
> ```sqf
> // Used as height in calls to SCRT_fnc_common_scanHorizon for A/A units
> GVAR(scanHorizonHeight) = 300;
> ```
>
> Then, across multiple files, refer to 300 by its global variable name:
>
> In `A3A\addons\core\functions\CREATE\fn_createAIAirplane.sqf`
> ```sqf
> /* ... */
> [gunner _veh, GVAR(scanHorizonHeight)] spawn SCRT_fnc_common_scanHorizon;
> /* ... */
> ```
>
> In `A3A\addons\scrt\Outpost\fn_outpost_createAaDistance.sqf`
> ```sqf
> /* ... */
> [_crewMan, EGVAR(core,scanHorizonHeight)] spawn SCRT_fnc_common_scanHorizon;
> /* ... */
> ```
>
> **Don't:**
>
> Do the opposite and just arbitrarily write "300".

While the value is now captured in a global variable, it remains _arbitrary_ per
se, but can be maintained easier and if the need arises, be promoted to a game
parameter due to its nature of a global variable.

# Code style

## Braces

All bracing MUST follow the [K&R][wiki-k_n_r] indentation style.

Braces (`{}`) which enclose a code block or scope MUST have their opening brace
on the same line as the introducing statement. The closing brace MUST follow the
same indentation as the introducing statement and MUST be placed on a new line.

> **Do:**
> ```sqf
> if (alive player) then {
>     player setVelocity[5, 5, 5]; // YEET
> } else {
>     /* well, something else */
> };
> ```
>
> **Don't:**
> ```sqf
> if (alive player) then
> {
>     player setVelocity[5, 5, 5]; // YEET
> }
> else
> {
>     /* still something else */
> }
> ```

Putting the opening brace in its own line wastes a lot of space, and keeping the
closing brace on the same level as the keyword makes it easier to recognize what
exactly the brace closes.

The same goes for class declarations which MUST follow K&R style.

> **Do:**
> ```sqf
> class B_MBT_01_arty_F {
>     class Turrets;
> };
>
> class MyArtillery: B_MBT_01_arty_F {
>     class Turrets: Turrets {
>         class OneCanNeverHaveEnoughTurrets {
>             // additional turret stuff
>         };
>     };
> };
> ```
>
> **Don't:**
> ```sqf
> class B_MBT_01_arty_F
> {
>     class Turrets;
> };
>
> class MyArtillery : B_MBT_01_arty_F
> {
>     class Turrets : Turrets
>     {
>         class OneCanNeverHaveEnoughTurrets
>         {
>             // additional turret stuff
>         };
>     };
> };
> ```
>
> Readability is ensured by indenting the sub-classes, not by introducing
> additional lines into the declaration.

One-liners MAY be used to save space when repetitively declaring minor changes
to a class.

> **Allowed:**
> ```sqf
> class GVAR(RscButton): RscButton { font = "Segoe UI"; };
> class GVAR(RscFrame): RscFrame { font = "Segoe UI"; };
> class GVAR(RscText): RscText { font = "Segoe UI"; };
> ```

As tempting as is seems, you MUST NOT skip the only semicolon within the braces.
Leaving those out leaves nasty RPT spam.

## Comments

### Inline

Inline comments MUST use `//`. Two shall be the number of forward slashes. No
more, no less. Two shall be number of forward slash occurences to introduce an
inline comment and the number of usages shall be two. Three shalt thou not use,
neither use thou one, excepting that thou then proceedeth to two. Four is right
out.

```sqf
//// Comment     // < nope
// Comment       // < yes
/* Comment */    // < yes
```

`/* */` MAY be used for larger comment blocks.

### In general

Let your fellow devs and code reviewers know what your code does. Code SHOULD be
documented through the function header or inline comments.

Critical sections of code SHOULD be documented stating their express purpose
and/or limitations or reasons of existance. Unnecessary tautologies MUST NOT be
written.

> **Do:**
> ```sqf
> // Find most injured but still living player's group's unit
> private _mostInjured = objNull;
> private _highestDamage = 0;
> units group player apply {
>     if (alive _x && {damage _x > _highestDamage}) then {
>         _mostInjured = _x;
>         _highestDamage = damage _x;
>     };
> };
>
> // Check if unit is a medic
> if (_unit getVariable[GVAR(medicalSkill), 0] > 0) { /* ... */ };
> ```
>
> **Don't:**
> ```sqf
> // Increase index
> INC(_index);
>
> // Get our variable "busy" from player
> private _isBusy = player getVariable[QGVAR(busy), false];
> ```

## Parentheses around conditions

Parentheses are elegant weapons from a more... [civilized age][xkcd-lisp].

They SHOULD appear as sparingly as possible without interfering with general
code readability.

> **Do:**
> ```sqf
> // Albeit unnecessary, this is allowed for readability purposes:
> private _value = (_array select 0) select 1;
> ```
>
> **Don't:**
> ```sqf
> // Unnecessary
> if (!(_condition)) then {};
> ```

Conditions in statements MUST be wrapped in parentheses. The negation operator
MAY be placed outside the wrap particularly for more complex conditions:

> **Do:**
> ```sqf
> if (_value) then {};
> if (!_value) then {};
> if !(_value && _otherValue && {_someOtherValue call FUNC(myFunc)}) then {};
> ```
>
> **Don't:**
> ```sqf
> if _condition then {};
> if !_condition then {};
> ```

## To write `and` `or` don't

Boolean operators SHOULD be preferred in their non-spelled out form `&&` or
`||` over the pascal-like `and` or `or` forms. The latter MAY still be used,
but mixing both forms MUST NOT happen.

> **Do:**
> ```sqf
> // Quite alright.
> if (_foo && { _bar || _plorp }) then {};
> // If you must
> if (_foo and { _bar or _plorp }) then {};
> ```
>
> **Don't:**
> ```sqf
> if (_foo and { _bar || _plorp }) then {};
> ```

## Complete boolean evaluation

For some reason, the creators of SQF have blessed us with complete boolean
evaluations of conditions which no other programming language does (aside from
Pascal which you have to _instruct_ to do).

While it's completely fair to abort the following condition after its first
part, SQF will still continue to evaluate the condition even if it can never
evaluate to `true`:

```sqf
private _value = false;
private _other = true;

if (_value || _other) then {};
```

That isn't too bad when it comes to comparing two variables, but the following
safety check fires blanks due to complete evaluation:

```sqf
// Second part _will_ be evaluated even if statement is satisfied by first condition
if ((isNil "_object") || (_object getVariable[QGVAR(foo), false])) then {};
```

That will still produce an "undefined variable" error message in the RPTs.

You MUST use braces to escape this logical fallacy:

```sqf
// No errors, braces used
if ((isNil "_object") || {_object getVariable[QGVAR(foo), false]}) then {};
```

## Ixnay on the `BIS_fnc_*`

Bohemia Interactive Scripts are wrapper functions that exist since 1.00.

They have been replaced by native engine functions and SHOULD be avoided. Their
documentation is sometimes incomplete or inconclusive. Did you know,
[BIS_fnc_getCfgData][biki-bis_fnc_getcfgdata] and
[BIS_fnc_getCfgDataArray][biki-bis_fnc_getcfgdataarray] both exist, have
different assertations on what they do, yet, are identical if you look at their
implementations?

If there are engine equivalents that unmask the sometimes undocumented or
unwanted special behaviors of `BIS_fnc_*` scripts, they SHALL be used.

[biki-addAction]: https://community.bistudio.com/wiki/addAction
[biki-assert]: https://community.bistudio.com/wiki/assert
[biki-bis_fnc_getcfgdata]: https://community.bistudio.com/wiki/BIS_fnc_getCfgData
[biki-bis_fnc_getcfgdataarray]: https://community.bistudio.com/wiki/BIS_fnc_getCfgDataArray
[biki-param]: https://community.bistudio.com/wiki/param
[biki-params]: https://community.bistudio.com/wiki/params
[editor-config]: https://editorconfig.org/#overview
[rfc2119]: https://datatracker.ietf.org/doc/html/rfc2119
[wiki-k_n_r]: https://en.wikipedia.org/wiki/Indentation_style#K&R
[xkcd-lisp]: https://xkcd.com/297/
