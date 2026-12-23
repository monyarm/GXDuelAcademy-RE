#include "global.h"
#include "structs/CardListData.h"
u32 GetCardLimit(u32 card); /* 1 forbidden, 2 limited, 3 semi-limited, 0 no limit */

/* 1 if the second list has more copies of a card than the banlist allows */
s32 F_080AB888(void) {
    struct CardListHalf *list = &CardListData.unk_0[1];
    s32 i;

    for (i = 0; i < list->count; i++) {
        u32 entry = *(u32 *)&list->entries[i];
        u16 limit = GetCardLimit(entry << 21 >> 21);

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
