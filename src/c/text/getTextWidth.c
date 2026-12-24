#include "global.h"
s32 GetCharacterWidth(void);
s32 GetSjisGlyphWidth(void);
s32 GetTextWidth(u8 *a0) {
    s32 sum2 = 0;
    while (*a0 != 0) {
        if ((s8)*a0 >= 0) {
            sum2 += GetCharacterWidth();
        } else {
            sum2 += GetSjisGlyphWidth();
            a0++;
        }
        a0++;
    }
    return sum2;
}
