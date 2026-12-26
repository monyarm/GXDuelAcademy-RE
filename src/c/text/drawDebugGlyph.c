#include "global.h"

/* a glyph of 8 rows, one bit per pixel (JustReturns_080DF228 drew a row) */
void DrawDebugGlyph(const u16 *glyph, s32 x, s32 y, u8 color) {
    s32 i;
    for (i = 0; i < 4; i++) {
        u16 rows = *glyph++;
        JustReturns_080DF228((u8)rows, x, y++, color);
        JustReturns_080DF228(HIGH_BYTE(rows), x, y++, color);
    }
}
