#include "global.h"
#include "structs/MapMenu.h"

void F_080DFCE0(const u8 *glyph, s32 x, s32 y, u8 color);
extern const u8 stat_font[][8];

/* draws a monster's ATK and DEF with the small digits */
void DrawAtkDef(u16 atk, u16 def) {
    s32 i;

    F_080DFCE0(stat_font[10], 26, 1, 8);
    F_080DFCE0(stat_font[11], 34, 1, 8);
    F_080DFCE0(stat_font[12], 64, 1, 8);
    F_080DFCE0(stat_font[13], 72, 1, 8);
    for (i = 0; i < 4; i++) {
        if (i == 0 || atk != 0) F_080DFCE0(stat_font[atk % 10], 54 - i * 4, 1, 8);
        atk /= 10;
    }
    for (i = 0; i < 4; i++) {
        if (i == 0 || def != 0) F_080DFCE0(stat_font[def % 10], 92 - i * 4, 1, 8);
        def /= 10;
    }
}
