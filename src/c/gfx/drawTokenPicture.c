#include "global.h"
#include "structs/MapMenu.h"

void CopyData(void *dst, const void *src, u32 size);
extern const u8 *token_pointer_table[];

/* draws a Token's picture: its map at `cell`, tiles from `tile` on, colors from `color` on */
void DrawTokenPicture(u16 *map, u16 cell, u16 token, u16 tile, u16 color) {
    u16 *pixels;
    u16 i, j;
    u16 number;

    map += cell;
    for (i = 0, number = tile / 2; i < 10; i++) {
        for (j = 0; j < 10; j++) map[j] = number++;
        map += 32;
    }
    CopyData(&PLTT[(color >> 4) * 32], token_pointer_table[token], 128);
    pixels = (u16 *)&VRAM[0x4000 + tile * 32];
    CopyData(pixels, token_pointer_table[token] + 128, 0x1900);
    for (i = 0; i < 0xC80; i++) {
        *pixels = (*pixels & 0x3F3F) + ((u8)color << 8 | (u8)color);
        pixels++;
    }
}
