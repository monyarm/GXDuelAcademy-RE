#include "global.h"
#include "game/text.h"
s32 GetTextWidth(const char *text) {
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
