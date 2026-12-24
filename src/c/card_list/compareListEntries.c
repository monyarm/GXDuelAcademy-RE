#include "global.h"
#include "structs/CardListData.h"

s32 F_080B7050(struct CardListEntry *entry);

s32 CompareListEntries(u16 list, s32 a, s32 b) {
    struct CardListEntry *first = &CardListData.lists[list].entries[a];

    return F_080B7050(&CardListData.lists[list].entries[b]) - F_080B7050(first);
}
