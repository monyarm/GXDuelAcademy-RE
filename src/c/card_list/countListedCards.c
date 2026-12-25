#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

/* the cards of the edited deck, and the copies in each group */
void CountListedCards(void) {
    u16 main_count = 0;
    u16 side_count = 0;
    u16 fusion_count = 0;
    struct CardListHalf *list;
    s32 i, j;

    switch (CardListData.screen) {
        case LIST_SCREEN_DECK_EDITOR:
        case LIST_SCREEN_SIDE_DECK_EDITOR:
            list = &CardListData.lists[1];
            if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR) {
                for (i = 0; i < list->count; i++) {
                    struct CardListEntry *entry = &list->entries[i];

                    if (IsFusionMonster(entry->card)) fusion_count += entry->location;
                    else side_count += entry->location;
                }
                list = &CardListData.lists[0];
            }
            for (i = 0; i < list->count; i++) {
                struct CardListEntry *entry = &list->entries[i];

                if (IsFusionMonster(entry->card)) fusion_count += entry->location;
                else if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR) main_count += entry->location;
                else {
                    side_count += entry->mark;
                    main_count += entry->location - entry->mark;
                }
            }
            CardListData.main_count = main_count;
            CardListData.side_count = side_count;
            CardListData.fusion_count = fusion_count;
            list = &CardListData.lists[1];
            for (i = 0; i < CARD_GROUPS; i++) {
                list->group_card_counts[i] = 0;
                for (j = 0; j < list->group_counts[i]; j++) {
                    struct CardListEntry *entry = &list->entries[list->groups[i][j]];

                    switch (CardListScreen.deck_part) {
                        case DECK_PART_MAIN:
                            list->group_card_counts[i] += entry->location - entry->mark;
                            break;
                        case DECK_PART_SIDE:
                            list->group_card_counts[i] += entry->mark;
                            break;
                        default:
                            list->group_card_counts[i] += entry->location;
                            break;
                    }
                }
            }
            if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR) {
                list = &CardListData.lists[0];
                for (i = 0; i < CARD_GROUPS; i++) {
                    list->group_card_counts[i] = 0;
                    for (j = 0; j < list->group_counts[i]; j++) {
                        struct CardListEntry *entry = &list->entries[list->groups[i][j]];

                        list->group_card_counts[i] += entry->location;
                    }
                }
            }
            break;
    }
}
