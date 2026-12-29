#include "global.h"
#include "game/text.h"

u32 MeasureText(s32 x, s32 y, u16 color, const char *text) {
    return MeasureTextWithClip(x, y, color, text, 0);
}
