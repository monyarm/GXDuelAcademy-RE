#include "global.h"
#include "structs/TextState.h"
extern const u8 stat_font[][8];
void DrawDebugGlyph(const u8 *glyph, u32 x, u32 y, u32 color);

/* draws an ATK (glyphs 10, 11) or DEF (12, 13) label and the value */
void DrawAtkDefValue(u32 unused, u32 value, u16 is_def) {
    s32 i = 0;

    if (is_def) {
        DrawDebugGlyph(stat_font[12], 26, 1, 8);
        DrawDebugGlyph(stat_font[13], 34, 1, 8);
    } else {
        DrawDebugGlyph(stat_font[10], 26, 1, 8);
        DrawDebugGlyph(stat_font[11], 34, 1, 8);
    }
    do {
        if (i == 0 || value != 0) DrawDebugGlyph(stat_font[value % 10], 58 - i * 4, 1, 8);
        value /= 10;
        i++;
    } while (value != 0);
}
