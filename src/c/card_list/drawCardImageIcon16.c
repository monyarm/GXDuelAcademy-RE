#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
void F_080DF0C4(u32 position, u32 a1, const u8 *tile, u32 a3);

/* one 8x8 tile after the other */
void DrawCardImageIcon16(u32 position, u16 a1, const u8 *tiles, u32 a3) {
    u16 x = position;
    u16 y = SCREEN_Y(position);

    F_080DF0C4(POSITION(x, y), a1, tiles, a3);
    tiles += 32;
    F_080DF0C4(POSITION(x + 8, y), a1, tiles, a3);
    tiles += 32;
    F_080DF0C4(POSITION(x, y + 8), a1, tiles, a3);
    tiles += 32;
    F_080DF0C4(POSITION(x + 8, y + 8), a1, tiles, a3);
}
