#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
extern const u16 *const pack_bitmap_table[];
extern const u16 pack_palettes[][48];

/* draws a pack's picture on the background, its colors from 160 on */
void RenderCardPackLayoutType1(u16 pack) {
    u16 *dst = (u16 *)((u8 *)&VRAM + 0x5100);
    const u16 *src = pack_bitmap_table[pack];
    u16 tile = 68;
    s32 i, j;

    for (i = 0; i < 0xB00; i++) {
        u16 pixels = *src++;
        u8 left = pixels;
        u8 right = pixels >> 8;

        if (left != 0) left += 160;
        if (right != 0) right += 160;
        *dst++ = left | right << 8;
    }
    LoadDataInWordChuncks((u8 *)&PLTT + 0x140, pack_palettes[pack], 96);
    dst = (u16 *)((u8 *)&VRAM + 0x1800);
    for (i = 0; i < 11; i++) {
        for (j = 0; j < 8; j++) *dst++ = tile++;
        dst += 24;
    }
}
