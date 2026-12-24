#include "global.h"
#include "structs/CardListData.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/CardListScreen.h"

extern const u16 card_total_number;

void DrawFirstListName(s32 row, struct CardListEntry *entry) {
    s32 tile;

    row %= 6;
    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    if (entry->card <= card_total_number && entry->card != 0) CardListScreen.draw_entry(4, 3, entry);
    tile = row * 58;
    CopyTextToBg((u8 *)&VRAM + 0xA840 + tile * 32, 0);
}
