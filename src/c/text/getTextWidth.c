#include "global.h"
s32 GetCharacterWidth(void);
s32 GetSjisGlyphWidth(void);
s32 GetTextWidth(u8 *text) {
    s32 width = 0;
    while (*text != 0) {
        if ((s8)*text >= 0) {
            width += GetCharacterWidth();
        } else {
            width += GetSjisGlyphWidth();
            text++;
        }
        text++;
    }
    return width;
}
