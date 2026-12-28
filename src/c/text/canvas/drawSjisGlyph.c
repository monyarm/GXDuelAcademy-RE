#include "global.h"

s32 DrawSjisGlyph(u16 character, u32 x, u32 y, u16 color) {
    return DrawGlyph(FindGlyph(character), x, y, color);
}
