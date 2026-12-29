#include "global.h"

extern const u16 debug_font[][4];

void DrawDebugCharacter(u8 character, s32 x, s32 y, u8 color) {
    const u16 *glyph = debug_font[character];
    s32 i;
    for (i = 4; i != 0; i--) {
        u16 rows = *glyph++;
        DrawGlyphRow8((u8)rows, x, y++, color);
        DrawGlyphRow8(HIGH_BYTE(rows), x, y++, color);
    }
}
