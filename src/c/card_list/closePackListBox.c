#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

void SetPopupDarkness(s32 level);
void SetPopupBlend(s32 level);
void LoadPackListSprites(void);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion);
void DarkenOtherRows(void);

/* 1 when the list is back */
u16 ClosePackListBox(void) {
    switch (CardListScreen.box_step) {
        case 0:
            if (++CardListScreen.box_frame <= 2) {
                SetPopupDarkness(2 - CardListScreen.box_frame);
                break;
            }
            SetPopupDarkness(0);
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 1:
            if (++CardListScreen.box_frame <= 4) {
                SetPopupBlend(4 - CardListScreen.box_frame);
                break;
            }
            CardListScreen.popup_shown = 0;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 2:
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            LoadPackListSprites();
            LoadChosenCardPicture(&CardListData.lists[0].entries[CardListData.lists[0].chosen]);
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 3:
            SetCardMotion(CARD_MOTION_ENTER);
            PackOpening.mode = LIST_MODE_CARDS;
            DarkenOtherRows();
            CardListScreen.rows_blended = 1;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            REG_DISPCNT |= DISPCNT_BG0;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 0;
            return 1;
    }
    return 0;
}
