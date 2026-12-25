#include "global.h"
#include "game/text.h"

/* two tiles of the color, the second without its last row, and a triangular corner in black */
void LoadListCornerTiles(u16 color) {
    u16 *tile = (u16 *)((u8 *)&VRAM + 0x8040);
    u8 corner[32];
    u32 pixel, pair, fill;
    s32 x, y, i;

    pixel = color;
    pixel &= 15;
    pair = pixel << 4 | pixel;
    fill = pair << 8 | pair;
    for (i = 0; i < 16; i++) *tile++ = fill;
    for (i = 0; i < 16; i++) {
        if (i < 14) *tile++ = fill;
        else *tile++ = 0;
    }
    FastClearMemory(corner, sizeof(corner));
    for (y = 0; y < 8; y++) {
        for (x = 0; x < 8; x++) {
            if (x < 7 - y) corner[y * 4 + x / 2] |= CARD_LIST_TEXT_BLACK << (x & 1) * 4;
        }
    }
    LoadDataInWordChuncks(tile, corner, sizeof(corner));
}
