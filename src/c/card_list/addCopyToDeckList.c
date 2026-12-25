#include "global.h"
#include "structs/CardListData.h"
#include "game/card.h"
#include "structs/CardListScreen.h"

void AddEntryToGroups(struct CardListEntry *entries, u32 layout, u32 index);

/* in the side deck if `side`; 0 if there are three */
s32 AddCopyToDeckList(u16 redraw, u16 side, struct CardListEntry *entries, u16 index) {
    struct CardListEntry *entry = &entries[index];

    if ((s32)entry->location <= 2) {
        entry->location++;
        if (side && !IsFusionMonster(entry->card)) entry->mark++;
        if (redraw) {
            u16 count = entry->location;

            switch (CardListScreen.deck_part) {
                case DECK_PART_MAIN:
                    count = count - entry->mark;
                    break;
                case DECK_PART_SIDE:
                    count = entry->mark;
                    break;
            }
            if (count == 1) AddEntryToGroups(entries, CardListScreen.deck_part, index);
        }
        return 1;
    }
    return 0;
}
