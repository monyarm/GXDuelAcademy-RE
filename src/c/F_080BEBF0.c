#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

void F_080BEBF0(u16 y) {
    u32 row = y & 7;
    u32 line = y >> 3;
    s32 i;
    if (TextState.pixels_4bpp) {
        for (i = 0; i <= 47; i++) {
            u8 *tile = &TextState.pixels[((i >> 2) + line * 12) * 64];
            u32 x = i & 3;
            x += row * 4;
            tile[x] = 0x88;
        }
    } else {
        for (i = 0; i <= 95; i++) {
            u8 *tile = &TextState.pixels[((i >> 3) + line * 12) * 64];
            u32 x = i & 7;
            x += row * 8;
            tile[x] = 8;
        }
    }
}
