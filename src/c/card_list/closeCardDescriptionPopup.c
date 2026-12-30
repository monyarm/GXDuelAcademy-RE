#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void SetPopupBlend(u32 frame);
void SetPopupDarkness(u16 level);
void DrawCardListCursor(void);
void LoadCardListSprites(void);
void LoadCardInfoSprites(void);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);

/* 1 when it is gone */
s32 CloseCardDescriptionPopup(void) {
    switch (CardListScreen.box_step) {
        case 0:
            CardListQueue.box_moving = 1;
            if (++CardListScreen.box_frame <= 3) {
                SetPopupDarkness(3 - CardListScreen.box_frame);
            } else {
                SetPopupDarkness(0);
                CardListScreen.box_frame = 0;
                CardListScreen.box_step++;
            }
            break;
        case 1:
            if (++CardListScreen.box_frame <= 4) {
                SetPopupBlend((u16)(4 - CardListScreen.box_frame));
            } else {
                CardListScreen.popup_shown = 0;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step++;
            }
            break;
        case 2:
            REG_BLDCNT = 0;
            REG_BLDALPHA = 0;
            REG_BLDY = 0;
            LoadCardListSprites();
            if (CardListData.screen == LIST_SCREEN_DUEL) LoadCardInfoSprites();
            LoadChosenCardPicture(&CardListData.lists[CardListData.active_list]
                                       .entries[CardListData.lists[CardListData.active_list].chosen]);
            CardListScreen.box_frame = 0;
            CardListScreen.box_step++;
            break;
        case 3:
            SetCardMotion(CARD_MOTION_ENTER);
            CardListScreen.mode = LIST_MODE_CARDS;
            DrawCardListCursor();
            CardListScreen.rows_blended = 1;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            CardListQueue.box_moving = 0;
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 0;
            return 1;
    }
    return 0;
}

void CardPopupStub(void) {}
