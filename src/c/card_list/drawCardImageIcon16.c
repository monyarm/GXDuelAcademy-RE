#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
void F_080DF0C4(u32 position, u32 a1, const u8 *tile, u32 a3);

/* draws a 16x16 icon, one 8x8 tile after the other */
void DrawCardImageIcon16(u32 position, u16 a1, const u8 *tiles, u32 a3) {
    u16 x = position;
    u16 y = position >> 16;

    F_080DF0C4(x | y << 16, a1, tiles, a3);
    tiles += 32;
    F_080DF0C4((x + 8) | y << 16, a1, tiles, a3);
    tiles += 32;
    F_080DF0C4(x | (y + 8) << 16, a1, tiles, a3);
    tiles += 32;
    F_080DF0C4((x + 8) | (y + 8) << 16, a1, tiles, a3);
}
