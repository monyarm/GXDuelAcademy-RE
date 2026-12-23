#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"

/* hands the entries of the list, in the order shown, to the caller */
s32 F_08088850(void) {
    struct CardListHalf *list = &CardListData.unk_0[0];
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry *entry = &list->entries[list->unk_12E8[0][i]];

        LoadDataInWordChuncks(CardListParams.unk_4 + i, entry, sizeof(*entry));
    }
    CardListParams.chosen_count = list->count;
    return 1;
}
