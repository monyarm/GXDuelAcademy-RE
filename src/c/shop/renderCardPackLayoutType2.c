#include "global.h"
#include "structs/MapMenu.h"
#include "game/gfx.h"

extern const u16 *const pack_bitmap_table[];
extern const u16 pack_palettes[][48];

/* draws a pack's picture into the sprite tiles, 2 to a row */
void RenderCardPackLayoutType2(u16 pack, u16 place) {
    u16 *dst = (u16 *)&OBJ_VRAM[0x2000 + ((place & 1) * 16 + (u16)((place >> 1) * 12) * 32) * 32];
    const u16 *src = pack_bitmap_table[pack];
    s32 i, j;

    for (i = 0; i < 11; i++) {
        for (j = 0; j < 256; j++) {
            u16 pixels = *src++;
            u8 left = pixels;
            u8 right = pixels >> 8;

            if (left != 0) left = left + (place * 3 + 4) * 16;
            if (right != 0) right = right + (place * 3 + 4) * 16;
            *dst++ = left | right << 8;
        }
        dst += 256;
    }
    LoadDataInWordChuncks(&OBJ_PLTT[0x80 + place * 96], pack_palettes[pack], sizeof(pack_palettes[pack]));
}
