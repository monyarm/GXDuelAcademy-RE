#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"

/* in the order shown */
s32 HandBackListEntries(void) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry *entry = &list->entries[list->unk_12E8[0][i]];

        LoadDataInWordChuncks(CardListParams.chosen_entries + i, entry, sizeof(*entry));
    }
    CardListParams.chosen_count = list->count;
    return 1;
}
