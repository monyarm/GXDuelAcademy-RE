#include "global.h"
#include "game/gfx.h"

extern const u16 card_bitmaps[][80 * 40];
extern const u8 card_palettes[][128];

void F_080D6688(u16 card) {
    const u16 *src = card_bitmaps[card];
    register u16 *dst asm("r4");
    s32 row, i;

    dst = (u16 *)((u8 *)&VRAM + 0x4EC0);
    for (row = 0; row < 10; row++) {
        for (i = 0; i < 0x140; i++) *dst++ = *src++ + 0x7070;
        dst += 0x80;
    }
    LoadDataInWordChuncks(BG_PALETTE(7), card_palettes[card], 128);
}
