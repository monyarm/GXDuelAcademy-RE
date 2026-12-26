#include "global.h"
#include "structs/TextState.h"

/* copies w * h 8bpp tiles, moving the pixels that are not transparent to a palette bank */
void CopyTilesToPaletteBank(u16 *dst, const u8 *src, u16 w, u16 h, u16 bank) {
    s32 i, j;

    for (i = 0; i < w * h; i++) {
        for (j = 0; j < 32; j++) {
            u8 left = src[0] != 0 ? src[0] + bank * 16 : 0;
            u8 right = src[1] != 0 ? src[1] + bank * 16 : 0;

            dst[j] = HALFWORD(left, right);
            src += 2;
        }
        dst += 32;
    }
}
