#include "global.h"

s32 MeasureTextWithClip(s32 x, s32 y, u16 color, s32 text, s32 a4);

s32 MeasureText(s32 x, s32 y, u16 color, s32 text) {
    return MeasureTextWithClip(x, y, color, text, 0);
}
