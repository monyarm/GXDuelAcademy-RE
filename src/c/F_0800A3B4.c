#include "global.h"
#include "structs/DuelState.h"

struct Struct0
{
    s32 field_0;
    u8 _pad0[8];
    u16 field_12;
};
void F_0800A3B4(u32 a0, u32 a1, u32 a2) {
    *(s32 *)&DuelState = *(s32 *)&DuelState & 4293926911 | 128 << 8;
    ((u16 *)&DuelState)[6] = a0;
    F_0800A334(a1, a2);
}
