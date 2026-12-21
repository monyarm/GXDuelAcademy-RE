#include "global.h"

extern u32 type_ptr_table_ui[];

u32 GetMiscStrings(u16 a0, u16 a1) {
    u32 idx = (u16)(a0 * 12 + a1);
    u32 lim = 120;
    if (idx >= lim) return 0;
    return type_ptr_table_ui[idx];
}
