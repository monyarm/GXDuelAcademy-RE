#include "global.h"
#include "game/text.h"
#include "structs/CardListScreen.h"

extern const u16 card_total_number;

void DrawCardListEntryText(void *tiles, struct CardListEntry *entry) {
    TextState.large = 1;
    InitTextCanvasClip(29, 2, 1, 12);
    if (entry->card <= card_total_number && entry->card != 0) CardListScreen.draw_entry(4, 3, entry);
    CopyTextToBg(tiles, 0);
}
