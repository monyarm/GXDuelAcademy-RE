#include "global.h"

s32 F_080E00C4(s32 x, s32 y, u16 color, s32 text, s32 a4);

s32 MeasureText(s32 x, s32 y, u16 color, s32 text) {
    return F_080E00C4(x, y, color, text, 0);
}
