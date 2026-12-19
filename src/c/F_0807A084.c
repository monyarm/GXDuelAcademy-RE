#include "global.h"

extern s32 deck_pool_table[];

struct Elem0
{
    s32 field_0;
    u8 _pad0[16];
};
s32 F_0807A084(u32 a0) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&deck_pool_table;
    return ((s32 *)p0[a0].field_0)[5];
}
