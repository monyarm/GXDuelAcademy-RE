#include "global.h"
#include "structs/MapMenu.h"
#include "structs/CardListScreen.h"

void AddOamEntry(u32 position, u32 attr, u16 tile);
void F_080E30D8(u32 position, u32 attr, u16 tile);
extern const u16 card_total_number;

/* draws one of the password screen's cards: its picture and its frame */
void DrawPasswordCard(u16 x, u16 y, u16 other) {
    u32 tile, palette;

    if (CardListScreen.card > card_total_number || CardListScreen.card == 0) return;
    if (other) tile = CardListScreen.unk_18DC_12 ? 0x390 : 0x310;
    else tile = CardListScreen.unk_18DC_12 >= 0 ? 0x390 : 0x310;
    F_080E30D8((x + 4) | (y + 12) << 16, 0x80, tile / 2 | 0x800);
    if (other) palette = CardListScreen.unk_18DC_12 ? 15 : 14;
    else palette = CardListScreen.unk_18DC_12 >= 0 ? 15 : 14;
    AddOamEntry(x | y << 16, 0xC0, palette << 12 | 0xB18);
}
