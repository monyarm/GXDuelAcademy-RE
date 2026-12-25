#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void AddOamEntry8bpp(u32 position, u32 attr, u16 tile);
extern const u16 card_total_number;

/* of the two places the pictures are loaded to in turns */
#define PICTURE_TILE(second)  ((second) ? 0x390 : 0x310)
#define FRAME_PALETTE(second) ((second) ? 15 : 14)
#define FRAME_TILE            0x318

/* the chosen card's picture and its frame, or (`current` 0) that of the card before */
void DrawChosenCard(u16 x, u16 y, u16 current) {
    u32 tile, palette;

    if (CardListScreen.card > card_total_number || CardListScreen.card == 0) return;
    if (current) tile = PICTURE_TILE(CardListScreen.picture_place);
    else tile = PICTURE_TILE(CardListScreen.picture_place >= 0);
    AddOamEntry8bpp(POSITION(x + 4, y + 12), OBJ_32x32, OBJ_TILE(tile / 2, 2, 0));
    if (current) palette = FRAME_PALETTE(CardListScreen.picture_place);
    else palette = FRAME_PALETTE(CardListScreen.picture_place >= 0);
    AddOamEntry(POSITION(x, y), OBJ_64x64, OBJ_TILE(FRAME_TILE, 2, palette));
}
