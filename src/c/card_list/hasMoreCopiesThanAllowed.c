#include "global.h"
#include "structs/CardListData.h"
u32 GetCardLimit(u32 card); /* 1 forbidden, 2 limited, 3 semi-limited, 0 no limit */

/* looks in the second list */
s32 HasMoreCopiesThanAllowed(void) {
    struct CardListHalf *list = &CardListData.lists[1];
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry entry = list->entries[i];
        u16 limit = GetCardLimit(entry.card);

        if (limit != 0) {
            switch (limit) {
                case 1:
                    return 1;
                case 2:
                    if (list->entries[i].location > 1) return 1;
                    break;
                case 3:
                    if (list->entries[i].location > 2) return 1;
                    break;
            }
        }
    }
    return 0;
}
