#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u16 *const pack_bitmap_table[];
extern const u16 pack_palettes[][48];

/* draws a pack's picture on the background, its colors from 160 on */
void RenderCardPackLayoutType1(u16 pack) {
    u16 *dst = BG_MAP_CELL(10, 0, 4);
    const u16 *src = pack_bitmap_table[pack];
    u16 tile = 68;
    s32 i, j;

    for (i = 0; i < 0xB00; i++) {
        u16 pixels = *src++;
        u8 left = pixels;
        u8 right = HIGH_BYTE(pixels);

        if (left != 0) left += 160;
        if (right != 0) right += 160;
        *dst++ = left | right << 8;
    }
    LoadDataInWordChuncks(BG_PALETTE(10), pack_palettes[pack], 96);
    dst = (u16 *)BG_MAP(3);
    for (i = 0; i < 11; i++) {
        for (j = 0; j < 8; j++) *dst++ = tile++;
        dst += 24;
    }
}
