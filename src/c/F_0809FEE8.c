#include "global.h"

extern u16 event_script_table[];
extern u32 event_scripts;

s32 F_0809FEE8(u32 a0) {
    return (event_script_table[a0] << 1) + (u32)&event_scripts;
}
