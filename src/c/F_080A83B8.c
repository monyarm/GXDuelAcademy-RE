#include "global.h"

extern u16 font_codes[];

s32 F_080A83B8(u8 *a0) {
    u32 v0;
    if (*(s8 *)(a0 + 0) >= 0) {
        return *a0 << 8;
    } else {
        v0 = *a0 << 8 | a0[1];
        if (v0 > 61439) v0 = font_codes[F_080DE640(v0)];
        return v0;
    }
}
