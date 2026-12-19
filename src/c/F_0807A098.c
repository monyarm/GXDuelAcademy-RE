#include "global.h"

extern u32 deck_pool_table;

struct Elem0
{
    s32 field_0;
    u8 _pad0[16];
};

s32 F_0807A098(u32 a0) {
    u32 *new_var2;
    int new_var;
    new_var = 4;
    new_var2 = &deck_pool_table;
    return ((struct Elem0 *)(((u32)new_var2) + new_var))[a0].field_0;
}
