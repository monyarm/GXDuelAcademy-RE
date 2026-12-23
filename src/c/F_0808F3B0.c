#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
void F_0808F314(u32 position, u32, const u8 *tile, u32);

/* draws a square of 2 x 2 tiles */
void F_0808F3B0(u32 position, u16 a, const u8 *tiles, u8 b) {
    u16 x = position;
    u16 y = position >> 16;

    F_0808F314(x | y << 16, a, tiles, b);
    tiles += 32;
    F_0808F314((x + 8) | y << 16, a, tiles, b);
    tiles += 32;
    F_0808F314(x | (y + 8) << 16, a, tiles, b);
    tiles += 32;
    F_0808F314((x + 8) | (y + 8) << 16, a, tiles, b);
}
