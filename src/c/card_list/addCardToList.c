#include "global.h"
#include "structs/CardListData.h"

u16 GetCardListCard(u32 list, u32 index);
s32 AddCopyToDeckList(u32 redraw, u32 side, struct CardListHalf *list, u16 index);
void AddToCardGroups(struct CardListHalf *list, u32 card, u16 entry);

u16 AddCardToList(u16 redraw, u16 append, u16 side, u16 half, u16 card) {
    struct CardListHalf *list = &CardListData.lists[half];
    u16 *count;
    struct CardListEntry *entry;
    s32 i;

    if (list->source == CARD_LIST_TRUNK) return 0;
    if (!append) {
        for (i = 0; i < list->count; i++) {
            if (GetCardListCard(half, i) == card) {
                entry = &list->entries[i];
                switch (list->source) {
                    case CARD_LIST_TRUNK:
                        break;
                    case CARD_LIST_DECK:
                        AddCopyToDeckList(redraw, side, list, i);
                        break;
                    default:
                        entry->location++;
                        break;
                }
                return i;
            }
        }
    }
    count = &list->count;
    entry = &list->entries[(*count)++];
    entry->mark = 0;
    entry->card = card;
    if (list->source == CARD_LIST_DECK) {
        entry->location = 0;
        AddCopyToDeckList(redraw, side, list, *count - 1);
    } else {
        entry->location = 1;
        if (redraw) {
            /* the loop only matters to the compiler */
            do {
                AddToCardGroups(list, card, *count - 1);
            } while (0);
        }
    }
    return *count - 1;
}
