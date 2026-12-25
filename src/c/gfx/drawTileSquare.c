#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
void F_0808F314(u32 position, u32, const u8 *tile, u32);

void DrawTileSquare(u32 position, u16 a, const u8 *tiles, u8 b) {
    u16 x = position;
    u16 y = SCREEN_Y(position);

    F_0808F314(POSITION(x, y), a, tiles, b);
    tiles += 32;
    F_0808F314(POSITION(x + 8, y), a, tiles, b);
    tiles += 32;
    F_0808F314(POSITION(x, y + 8), a, tiles, b);
    tiles += 32;
    F_0808F314(POSITION(x + 8, y + 8), a, tiles, b);
}
