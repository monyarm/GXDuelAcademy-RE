#include "global.h"

extern u32 deck_pool_table;

struct Elem0
{
    s32 field_0;
    u8 _pad0[16];
};
struct Elem1
{
    u16 field_0;
    u16 field_2;
    u16 field_4;
    u16 field_6;
};
void F_0807A33C(s32 a0, s32 a1) {
    struct Elem1 *v0;
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&deck_pool_table;
    v0 = (struct Elem1 *)((s32 *)p0[a0].field_0)[4];
    if (v0 != 0) {
        if (a1 < (s32)F_0807A084(a0))
            QueueActionParams3(v0[a1].field_0, v0[a1].field_2, v0[a1].field_4, v0[a1].field_6);
    }
}
