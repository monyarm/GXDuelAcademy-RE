#include "global.h"

extern const void *const duelist_pal_root[];
extern const u16 *const *const duelist_bmp_root[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* loads a duelist's portrait as an 8bpp OBJ whose colors start at a palette (color 0 stays transparent) */
void LoadDuelistPortraitAt(s32 duelist, u8 variant, u16 tile, u8 palette) {
    const u16 *src;
    u16 *dst;
    s32 half, row, i;

    LoadDataInWordChuncks(OBJ_PALETTE(palette), duelist_pal_root[duelist], 64 * 2);
    src = duelist_bmp_root[duelist][variant];
    dst = (u16 *)OBJ_TILE_ADDRESS(tile);
    for (half = 0; half < 2; half++) {
        for (row = 0; row < 4; row++) {
            for (i = 0; i < 8 * 32; i++) {
                u16 pixels = *src;
                u32 old = pixels;

                if (pixels & 0xFF00) pixels += MAP_TILE(0, palette & 15);
                if (old & 0xFF) pixels += (palette & 15) * 16;
                dst[i] = pixels;
                src++;
            }
            dst += 0x200;
        }
        dst = (u16 *)OBJ_TILE_ADDRESS(tile + 16);
    }
}
