#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void F_080B6854(s32 level);
void F_080B6828(s32 level);
void F_080D47C8(void);
void CardDisplayRenderer(struct CardListEntry *entry);
void SetCardMotion(u32);
void DarkenOtherRows(void);

/* 1 when the list is back */
u16 ClosePackListBox(void) {
    switch (CardListScreen.box_step) {
        case 0:
            if (++CardListScreen.box_frame <= 2) {
                F_080B6854(2 - CardListScreen.box_frame);
                break;
            }
            F_080B6854(0);
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 1:
            if (++CardListScreen.box_frame <= 4) {
                F_080B6828(4 - CardListScreen.box_frame);
                break;
            }
            CardListScreen.unk_18E4_1 = 0;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 2:
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            F_080D47C8();
            CardDisplayRenderer(&CardListData.lists[0].entries[CardListData.lists[0].chosen]);
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 3:
            SetCardMotion(5);
            PackOpening.unk_17A4_9 = 0;
            DarkenOtherRows();
            CardListScreen.unk_1818_0 = 1;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            REG_DISPCNT |= DISPCNT_BG0;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 0;
            return 1;
    }
    return 0;
}
