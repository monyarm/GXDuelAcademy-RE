#include "global.h"
#include "structs/TextState.h"

extern const void *const duelist_pal_root[];
extern const u16 *const *const duelist_bmp_root[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* loads a duelist's portrait as an 8bpp OBJ in colors 96.. (color 0 stays transparent) */
void F_080BA5FC(s32 duelist, u8 variant) {
    const u16 *src;
    u16 *dst;
    s32 row, i;

    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 96 * 2, duelist_pal_root[duelist], 64 * 2);
    src = duelist_bmp_root[duelist][variant];
    dst = (u16 *)((u8 *)&OBJ_VRAM + 0x2400);
    for (row = 0; row < 8; row++) {
        for (i = 0; i < 8 * 32; i++) {
            u16 pixels = *src;
            u32 old = pixels;
            if (pixels & 0xFF00) pixels += 96 << 8;
            if (old & 0xFF) pixels += 96;
            dst[i] = pixels;
            src++;
        }
        dst += 0x200;
    }
}
