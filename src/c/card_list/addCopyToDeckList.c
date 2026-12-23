#include "global.h"
#include "structs/CardListData.h"
#include "game/card.h"
#include "structs/CardListScreen.h"

void F_080AA8DC(struct CardListEntry *entries, u32 layout, u32 index);

/* one more copy of an entry's card, in the side deck if `side`; 0 if there are three */
s32 AddCopyToDeckList(u16 redraw, u16 side, struct CardListEntry *entries, u16 index) {
    struct CardListEntry *entry = &entries[index];

    if ((s32)entry->location <= 2) {
        entry->location++;
        if (side && !IsFusionMonster(entry->card)) entry->unk_0_19++;
        if (redraw) {
            u16 count = entry->location;

            switch (CardListScreen.unk_180C_5) {
                case 1:
                    count = count - entry->unk_0_19;
                    break;
                case 2:
                    count = entry->unk_0_19;
                    break;
            }
            if (count == 1) F_080AA8DC(entries, CardListScreen.unk_180C_5, index);
        }
        return 1;
    }
    return 0;
}
