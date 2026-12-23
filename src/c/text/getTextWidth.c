#include "global.h"
s32 F_080DE6B8(void);
s32 GetSjisGlyphWidth(void);
s32 GetTextWidth(u8 *a0) {
    s32 sum2 = 0;
    while (*a0 != 0) {
        if ((s8)*a0 >= 0) {
            sum2 += F_080DE6B8();
        } else {
            sum2 += GetSjisGlyphWidth();
            a0++;
        }
        a0++;
    }
    return sum2;
}
