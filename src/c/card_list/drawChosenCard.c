#include "global.h"
#include "game/card.h"
#include "game/card_list_tiles.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void AddOamEntry8bpp(u32 position, u32 attr, u16 tile);

/* of the two places the pictures are loaded to in turns */
#define PICTURE_TILE(second)  ((second) ? LIST_TILE_CARD_PICTURE + 4 * 32 : LIST_TILE_CARD_PICTURE)
#define FRAME_PALETTE(second) ((second) ? 15 : 14)

/* the chosen card's picture and its frame, or (`current` 0) that of the card before */
void DrawChosenCard(u16 x, u16 y, u16 current) {
    u32 tile, palette;

    if (CardListScreen.card > card_total_number || CardListScreen.card == 0) return;
    if (current) tile = PICTURE_TILE(CardListScreen.picture_place);
    else tile = PICTURE_TILE(CardListScreen.picture_place >= 0);
    AddOamEntry8bpp(POSITION(x + 4, y + 12), OBJ_32x32, OBJ_TILE(tile / 2, 2, 0));
    if (current) palette = FRAME_PALETTE(CardListScreen.picture_place);
    else palette = FRAME_PALETTE(CardListScreen.picture_place >= 0);
    AddOamEntry(POSITION(x, y), OBJ_64x64, OBJ_TILE(LIST_TILE_CARD_FRAMES, 2, palette));
}
