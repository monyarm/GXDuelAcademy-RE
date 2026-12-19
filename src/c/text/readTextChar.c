#include "global.h"

extern u16 font_codes[];

s32 ReadTextChar(u8 *a0) {
    u32 v0;
    if (*(s8 *)(a0 + 0) >= 0) {
        return *a0 << 8;
    } else {
        v0 = *a0 << 8 | a0[1];
        if (v0 > 61439) v0 = font_codes[FindGlyph(v0)];
        return v0;
    }
}
