#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void F_080B6854(s32 level);
void F_080B6828(s32 level);
void F_080D47C8(void);
void CardDisplayRenderer(struct CardListEntry *entry);
void F_080B8B58(u32);
void F_080D4984(void);

/* closes the box over the list of a pack's cards; 1 when the list is back */
u16 ClosePackListBox(void) {
    switch (CardListScreen.unk_1901) {
        case 0:
            if (++CardListScreen.unk_1902 <= 2) {
                F_080B6854(2 - CardListScreen.unk_1902);
                break;
            }
            F_080B6854(0);
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            break;
        case 1:
            if (++CardListScreen.unk_1902 <= 4) {
                F_080B6828(4 - CardListScreen.unk_1902);
                break;
            }
            CardListScreen.unk_18E4_1 = 0;
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            break;
        case 2:
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            F_080D47C8();
            CardDisplayRenderer(&CardListData.unk_0[0].entries[CardListData.unk_0[0].unk_70C0_0]);
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901++;
            break;
        case 3:
            F_080B8B58(5);
            PackOpening.unk_17A4_9 = 0;
            F_080D4984();
            CardListScreen.unk_1818_0 = 1;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            REG_DISPCNT |= DISPCNT_BG0;
            CardListScreen.unk_1902 = 0;
            CardListScreen.unk_1901 = 0;
            return 1;
    }
    return 0;
}
