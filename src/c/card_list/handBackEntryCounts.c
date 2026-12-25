#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"

/* with the counters chosen for each */
s32 HandBackEntryCounts(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 i;

    if (CardListParams.required_count <= (u32)CardListParams.chosen_count) {
        for (i = 0; i < list->count; i++) {
            struct CardListEntry *entry = &CardListParams.chosen_entries[i];

            LoadDataInWordChuncks(entry, &list->entries[i], sizeof(*entry));
            entry->count = CardListParams.counters[i];
        }
        CardListParams.chosen_count = list->count;
        return 1;
    }
    return 0;
}
