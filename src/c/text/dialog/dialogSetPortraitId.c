// flags: -O2 -fno-cse-follow-jumps
#include "global.h"
#include "structs/SysState.h"

struct Struct0
{
    union
    {
        s32 word;
        u16 half[2];
    } field_0;
};

struct Struct0 *DialogSetPortraitId(u32 a0) {
    struct Struct0 *v0;
    s32 w0;
    w0 = 228 << 1;
    v0 = (struct Struct0 *)(*((s32 *)(((u32)(&SysState)) + w0)));
    if (v0 != 0) {
        w0 = 1;
        if (a0 < w0) {
            a0 = 1;
        }
        if (a0 > 255) {
            a0 = 255;
        }
        ((struct Struct0 *)(((u8 *)v0) + (168 << 1)))->field_0.word =
            ((u16)a0) | (((struct Struct0 *)(((u8 *)v0) + (168 << 1)))->field_0.half[1] << 16);
        return (struct Struct0 *)(((u8 *)v0) + (168 << 1));
    } else {
        return v0;
    }
}
