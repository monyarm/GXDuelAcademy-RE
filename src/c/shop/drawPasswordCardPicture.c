#include "global.h"
#include "video.h"
#include "game/gfx.h"

#define PICTURE_ROWS  10
#define PICTURE_TILES 10
#define FIRST_TILE    315
#define FIRST_COLOR   112

extern const u16 card_bitmaps[][PICTURE_ROWS * PICTURE_TILES * 32];
extern const u8 card_palettes[][128];

/* the card's picture on the background, whose tiles run in rows of 14 there */
void DrawPasswordCardPicture(u16 card) {
    u16 *to = (u16 *)&VRAM;
    const u16 *picture = card_bitmaps[card];
    s32 row;
    s32 i;

    to += FIRST_TILE * 32;
    for (row = 0; row < PICTURE_ROWS; row++) {
        for (i = 0; i < PICTURE_TILES * 32; i++) *to++ = *picture++ + HALFWORD(FIRST_COLOR, FIRST_COLOR);
        to += 4 * 32;
    }
    LoadDataInWordChuncks(BG_COLOR(FIRST_COLOR), card_palettes[card], 128);
}
