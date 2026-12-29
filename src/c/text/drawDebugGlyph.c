#include "global.h"

/* a glyph of 8 rows, one bit per pixel */
void DrawDebugGlyph(const u16 *glyph, s32 x, s32 y, u8 color) {
    s32 i;
    for (i = 0; i < 4; i++) {
        u16 rows = *glyph++;
        DrawGlyphRow8((u8)rows, x, y++, color);
        DrawGlyphRow8(HIGH_BYTE(rows), x, y++, color);
    }
}
