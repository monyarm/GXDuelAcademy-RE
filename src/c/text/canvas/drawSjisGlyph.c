#include "global.h"
#include "game/text.h"

s32 DrawSjisGlyph(u16 character, s32 x, s32 y, u16 color) {
    return DrawGlyph(FindGlyph(character), x, y, color);
}
