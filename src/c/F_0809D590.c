#include "global.h"
#include "structs/MapMenu.h"

extern const u8 card_bitmaps[][80 * 80];
extern const u16 card_palettes[][64];
void CopyData(void *dst, const void *src, u32 size);

/* loads a card's picture into OBJ tiles from `tile` on, its colors from `color` on */
void F_0809D590(s32 card, s32 tile, s32 color) {
    const u8 *src = card_bitmaps[card];
    u8 *dst = (u8 *)&OBJ_VRAM + tile * 32;
    u32 y, x;

    for (y = 0; y < 10; y++) {
        u16 *pixels = (u16 *)dst;
        CopyData(dst, src, 640);
        src += 640;
        dst += 640;
        if (color != 0)
            for (x = 0; x < 320; x++) {
                *pixels = (*pixels & 0x3F3F) + ((u8)color << 8 | (u8)color);
                pixels++;
            }
        dst += 384;
    }
    CopyData((u16 *)&OBJ_PLTT + color, card_palettes[card], 128);
}
