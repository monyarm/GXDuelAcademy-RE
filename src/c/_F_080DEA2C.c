#include "global.h"

void F_080DEA2C(u32 *tiles, s32 x, s32 shift, const u16 *glyph, u8 color) {
    register u32 ink asm("r8");
    register u32 col asm("r4");
    register u32 *tiles_reg asm("r6");
    u32 bits;
    u32 top;
    u32 nibble;
    s32 tile;
    s32 i;
    asm("ldr %0, [sp, #36]" : "=r"(col));
    tiles_reg = tiles;
    bits = (((u32)((*glyph) << 16)) >> x) << shift;
    tile = 0;
    top = 0x80000000;
    ink = col << 28;
    nibble = 15 << 28;
    for (; tile < 3; tile++) {
        u32 pixels = 0;
        u32 mask = 0;
        u32 old = *tiles_reg;
        u32 *next = tiles_reg + 8;
        for (i = 0; i < 8; i++) {
            pixels >>= 4;
            mask >>= 4;
            if (bits & top) {
                pixels |= ink;
                mask |= nibble;
            }
            bits <<= 1;
        }
        *tiles_reg = (old & (~mask)) | pixels;
        tiles_reg = next;
    }
}
