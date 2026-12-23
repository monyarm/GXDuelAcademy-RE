#include "global.h"
#include "structs/CardListData.h"

s32 F_080B7450(u16 *entries, s32 a, s32 b); /* swaps two */

/* sorts part of a card list (quicksort) with the comparison in use, equal entries by their place */
void SortCardListRange(u16 half, u16 *entries, s32 first, s32 last, u16 descending) {
    s32 split, i;

    if (first >= last) return;
    F_080B7450(entries, first, (first + last) / 2);
    split = first;
    for (i = first + 1; i <= last; i++) {
        s32 order = ((s32 (*)(u32, u32, u32))CardListData.unk_E190)(half, entries[i], entries[first]);

        if (order == 0) {
            const struct CardListEntry *a = &CardListData.unk_0[half].entries[entries[i]];
            const struct CardListEntry *b = &CardListData.unk_0[half].entries[entries[first]];

            order = a->count - b->count;
            if (descending) order = -order;
        }
        if (!descending) {
            if (order < 0) F_080B7450(entries, ++split, i);
        } else {
            if (order > 0) F_080B7450(entries, ++split, i);
        }
    }
    F_080B7450(entries, first, split);
    SortCardListRange(half, entries, first, split - 1, descending);
    SortCardListRange(half, entries, split + 1, last, descending);
}
