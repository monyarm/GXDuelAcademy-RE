#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void AddOamEntry8bpp(u32 position, u32 attr, u16 tile);
extern const u16 card_total_number;

/* the chosen card's picture and its frame, or (`current` 0) that of the card before */
void DrawChosenCard(u16 x, u16 y, u16 current) {
    u32 tile, palette;

    if (CardListScreen.card > card_total_number || CardListScreen.card == 0) return;
    if (current) tile = CardListScreen.picture_place ? 0x390 : 0x310;
    else tile = CardListScreen.picture_place >= 0 ? 0x390 : 0x310;
    AddOamEntry8bpp(POSITION(x + 4, y + 12), OBJ_32x32, tile / 2 | 0x800);
    if (current) palette = CardListScreen.picture_place ? 15 : 14;
    else palette = CardListScreen.picture_place >= 0 ? 15 : 14;
    AddOamEntry(POSITION(x, y), OBJ_64x64, palette << 12 | 0xB18);
}
