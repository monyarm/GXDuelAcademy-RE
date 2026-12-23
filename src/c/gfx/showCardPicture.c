#include "global.h"

extern const u8 card_palettes[][128];
extern const u8 card_bitmaps[][80 * 80];
void CopyData(void *dst, const void *src, u32 size);

/* shows a card's picture: its cells at `cell` of a map, its tiles at `tile`, its colours at `color` */
void ShowCardPicture(u16 *map, u16 cell, u16 card, u16 tile, u16 color) {
    u16 i, x, number;
    u16 *pixels;

    map += cell;
    for (i = 0, number = tile / 2; i < 10; i++) {
        for (x = 0; x < 10; x++) map[x] = number++;
        map += 32;
    }
    CopyData((u16 *)&PLTT + (color >> 4) * 16, card_palettes[card], 128);
    pixels = (u16 *)((u8 *)&VRAM + 0x4000 + tile * 32);
    CopyData(pixels, card_bitmaps[card], sizeof(card_bitmaps[0]));
    for (i = 0; i < 3200; i++) {
        *pixels = (*pixels & 0x3F3F) + ((u8)color << 8 | (u8)color);
        pixels++;
    }
}
