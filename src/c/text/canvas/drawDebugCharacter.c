#include "global.h"

extern const u16 debug_font[][4];

void DrawDebugCharacter(u8 character, s32 x, s32 y, u8 color) {
    const u16 *glyph = debug_font[character];
    s32 i;
    for (i = 4; i != 0; i--) {
        u16 rows = *glyph++;
        JustReturns_080DF228((u8)rows, x, y++, color);
        JustReturns_080DF228(HIGH_BYTE(rows), x, y++, color);
    }
}
