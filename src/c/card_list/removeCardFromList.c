#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void LoadDataInWordChuncks(void *dst, const void *src, u32 size);

/* takes one copy away; `keep_side` leaves those in the side deck. 0 if the entry is still shown */
s32 RemoveCardFromList(u16 keep_side, u16 half, u16 index) {
    struct CardListHalf *list = &CardListData.lists[half];
    s32 stays = 0;
    struct CardListEntry *entry;
    s32 i, j;

    if (list->source == CARD_LIST_TRUNK) return 0;
    if (index >= list->count) return 0;
    entry = &list->entries[index];
    if (entry->location > 1) {
        entry->location--;
        stays = 1;
        if (!keep_side && entry->mark > 0) entry->mark--;
        if (entry->mark > entry->location) entry->mark = entry->location;
        if (list->source != CARD_LIST_DECK) return 0;
        switch (CardListScreen.deck_part) {
            case DECK_PART_MAIN:
                if (entry->location - entry->mark > 0) return 0;
                break;
            case DECK_PART_SIDE:
                if (entry->mark != 0) return 0;
                break;
            default:
                return 0;
        }
    }
    if (!stays) {
        LoadDataInWordChuncks(&list->entries[index], &list->entries[index + 1],
                              (list->count - index - 1) * 4);
        list->count--;
    }
    for (i = 0; i < CARD_GROUPS; i++) {
        for (j = 0; j < list->group_counts[i]; j++) {
            if (list->groups[i][j] == index) {
                LoadDataInWordChuncks(&list->groups[i][j], &list->groups[i][j + 1],
                                      (list->group_counts[i] - j - 1) * 2);
                list->group_counts[i]--;
            }
            if (list->groups[i][j] > index) list->groups[i][j]--;
        }
    }
    return 1;
}
