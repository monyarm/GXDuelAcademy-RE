#include "global.h"
#include "structs/DuelState.h"

struct Struct0
{
    s32 field_0;
    u16 field_4;
    s32 field_8;
};
void F_0800A464(u32 a0, u32 a1) {
    s32 v0;
    v0 = *(s32 *)&DuelState;
    *(s32 *)&DuelState = v0 & 4293926911 | 216 << 10;
    ((u16 *)&DuelState)[2] = a0;
    ((s32 *)&DuelState)[2] = a1;
    F_0800A31C((v0 & 4293926911 | 216 << 10) << 12 >> 25, 0, 0, 0);
}
