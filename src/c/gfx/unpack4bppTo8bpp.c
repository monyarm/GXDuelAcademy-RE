#include "global.h"
#include "structs/TextState.h"

/* unpacks 4bpp pixels to 8bpp in a 16-color palette */
void Unpack4bppTo8bpp(u16 *dst, const u8 *src, u16 palette, u32 size) {
    u32 i;

    for (i = 0; i < size >> 1; i++) {
        u8 left = (*src & 0xF) | (palette << 4);
        u8 right = ((*src & 0xF0) >> 4) | (palette << 4);

        *dst = left | (right << 8);
        src++;
        dst++;
    }
}
