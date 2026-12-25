#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "game/duel.h"

void ClearChosenEntries(void) {
    s32 count = CardListParams.required_count;
    s32 i;

    switch ((s32)CardListParams.purpose) {
        case LIST_PUT_IN_ORDER:
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            count = CardListData.lists[0].count;
    }
    for (i = 0; i < count; i++) {
        struct CardListEntry *entry = &CardListParams.chosen_entries[i];

        entry->location = LOCATION_NONE;
        entry->card = 0;
        entry->mark = 0;
    }
}
