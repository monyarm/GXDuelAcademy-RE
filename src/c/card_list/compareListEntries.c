#include "global.h"
#include "structs/CardListData.h"

s32 GetMarkSortKey(const struct CardListEntry *entry);

s32 CompareListEntries(u16 list, s32 a, s32 b) {
    struct CardListEntry *first = &CardListData.lists[list].entries[a];

    return GetMarkSortKey(&CardListData.lists[list].entries[b]) - GetMarkSortKey(first);
}
