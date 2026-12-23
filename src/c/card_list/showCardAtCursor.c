#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080AF904(struct CardListEntry *entry);
void F_080AFE70(u32 list, u32 entry);
void CardDisplayRenderer(struct CardListEntry *entry);
void F_080B986C(void);

/* chooses the entry the cursor is on and shows its card */
void ShowCardAtCursor(void) {
    struct CardListHalf *half = &CardListData.unk_0[CardListData.unk_E188_15];
    struct CardListEntry *entry;

    half->unk_70C0_0 =
        half->unk_12E8[half->unk_70C0_12][CardListScreen.scroll[CardListData.unk_E188_15].top +
                                          CardListScreen.scroll[CardListData.unk_E188_15].cursor] &
        0xFFF;
    entry = &CardListData.unk_0[CardListData.unk_E188_15]
                 .entries[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_0];
    F_080AF904(entry);
    F_080AFE70(CardListData.unk_E188_15, half->unk_70C0_0);
    CardDisplayRenderer(entry);
    F_080B986C();
}
