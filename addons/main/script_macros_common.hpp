#define MAINPREFIX z
#include "\x\cba\addons\main\script_macros_common.hpp"

#undef PREP
#undef PREPMAIN
#ifdef DISABLE_COMPILE_CACHE
    #define LINKEFUNC(component1,var1) { call EFUNC(component1,var1) }
    #define LINKFUNC(var1) { call FUNC(var1) }
    #define LINKFUNCMAIN(var1) { call FUNCMAIN(var1) }
    #define PREP(var1) TRIPLES(ADDON,fnc,var1) = compile preprocessFileLineNumbers 'PATHTO_SYS(PREFIX,COMPONENT_F,functions\DOUBLES(fnc,var1))'
    #define PREPMAIN(var1) TRIPLES(PREFIX,fnc,var1) = compile preprocessFileLineNumbers 'PATHTO_SYS(PREFIX,COMPONENT_F,functions\DOUBLES(fnc,var1))'
#else
    #define LINKEFUNC(component1,var1) EFUNC(component1,var1)
    #define LINKFUNC(var1) FUNC(var1)
    #define LINKFUNCMAIN(var1) FUNCMAIN(var1)
    #define PREP(var1) ['PATHTO_SYS(PREFIX,COMPONENT_F,functions\DOUBLES(fnc,var1))', 'TRIPLES(ADDON,fnc,var1)'] call SLX_XEH_COMPILE_NEW
    #define PREPMAIN(var1) ['PATHTO_SYS(PREFIX,COMPONENT_F,functions\DOUBLES(fnc,var1))', 'TRIPLES(PREFIX,fnc,var1)'] call SLX_XEH_COMPILE_NEW
#endif

#undef PATHTO_FNC
#define PATHTO_FNC(func) class func {\
    file = QPATHTOF(functions\DOUBLES(fnc,func).sqf);\
    CFGFUNCTION_HEADER;\
    RECOMPILE;\
}

#ifndef QPREFIX
    #define QPREFIX QUOTE(PREFIX)
#endif
#ifndef QQPREFIX
    #define QQPREFIX QUOTE(QUOTE(PREFIX))
#endif

#ifndef QQUOTE
    #define QQUOTE(x) QUOTE(QUOTE(x))
#endif

#ifndef QELSTRING
    #define QELSTRING(section,string) QUOTE(ELSTRING(section,string))
#endif

#ifndef LQELSTRING
    #define LQELSTRING(section,string) localize QELSTRING(section,string)
#endif

#ifndef DEBUG_SYNCHRONOUS
    #undef LOG_SYS
    #ifndef DEBUG_WITH_TRACE
        #define LOG_SYS(LEVEL,MESSAGE) LOG_SYS_FORMAT(LEVEL,MESSAGE) call CBA_fnc_log
    #else
        #define LOG_SYS(LEVEL,MESSAGE) if !(toLowerANSI(LEVEL) in ['trace','error','warning']) then { \
            LOG_SYS_FORMAT(LEVEL,MESSAGE) call CBA_fnc_log; \
        } else { \
            private _stack = diag_stacktrace; \
            reverse _stack; \
            LOG_SYS_FORMAT(LEVEL,MESSAGE) call CBA_fnc_log; \
            _stack apply { \
                _x params['_fnc','_line']; \
                format['    [] %1 %2',_line,_fnc] call CBA_fnc_log; \
            }; \
        }
    #endif
#endif
