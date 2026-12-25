#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void AddToCardGroups(struct CardListHalf *list, u32 card, u32 entry);
void AddFusionToCardGroups(struct CardListHalf *list, u32 card, u32 entry);

/* unless the shown part of the deck leaves the card out */
void AddEntryToGroups(struct CardListHalf *list, u16 part, u16 index) {
    struct CardListEntry *entry = &list->entries[index];
    u16 card = entry->card;
    u16 copies = entry->location;
    u16 side = entry->mark;

    switch (part) {
        case DECK_PART_MAIN:
            if (IsFusionMonster(card)) return;
            if (side == copies) return;
            break;
        case DECK_PART_SIDE:
            if (IsFusionMonster(card)) return;
            if (side == 0) return;
            break;
        case DECK_PART_FUSION:
            if (IsFusionMonster(card)) AddFusionToCardGroups(list, card, index);
            return;
    }
    AddToCardGroups(list, card, index);
}
