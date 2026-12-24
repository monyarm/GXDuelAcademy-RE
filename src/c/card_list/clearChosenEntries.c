#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "game/duel.h"

void ClearChosenEntries(void) {
    s32 count = CardListParams.required_count;
    s32 i;

    switch ((s32)CardListParams.unk_8_0) {
        case 7:
        case 8:
        case 9:
            count = CardListData.lists[0].count;
    }
    for (i = 0; i < count; i++) {
        struct CardListEntry *entry = &CardListParams.chosen_entries[i];

        entry->location = LOCATION_NONE;
        entry->card = 0;
        entry->unk_0_19 = 0;
    }
}
