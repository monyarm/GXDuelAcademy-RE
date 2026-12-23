#include "global.h"

s32 DrawSjisGlyph(u16 a0, u32 a1, u32 a2, u16 a3) {
    return DrawGlyph(FindGlyph(a0), a1, a2, a3);
}
