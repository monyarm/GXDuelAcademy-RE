#include "global.h"
#include "structs/PackOpening.h"

extern const u16 *const pack_small_bitmap_table[];
extern const u16 pack_small_palettes[][48];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

void RenderCardPackTiles(u16 pack) {
    const u16 *src = pack_small_bitmap_table[pack];
    s16 set;
    u16 *dst;
    u32 palette;
    s32 i;

    set = (u16)(PackOpening.picture_set + 1) & 1;
    dst = (u16 *)((u8 *)&VRAM + 0xD3C0 + (set * 108 << 5));
    palette = set * 3 + 10;
    for (i = 0; i < 48 * 72 / 2; i++) {
        u16 pixels = *src++;
        u8 left = pixels;
        u8 right = HIGH_BYTE(pixels);

        if (left) left += palette * 16;
        if (right) right += palette * 16;
        *dst++ = left | right << 8;
    }
    LoadDataInWordChuncks(BG_PALETTE(palette), pack_small_palettes[pack], 96);
}
