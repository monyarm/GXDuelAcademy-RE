#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void SetCardMotion(enum CardMotion);
void RunPopupOpening(void);
void DrawCardDescriptionPopup(struct CardListEntry *entry);

/* 1 at the end */
s32 OpenCardDescriptionPopup(void) {
    switch (CardListScreen.box_step) {
        case 0:
            SetCardMotion(CARD_MOTION_LEAVE);
            CardListScreen.mode = LIST_MODE_DESCRIPTION;
            CardListQueue.box_moving = 1;
            CardListScreen.box_step++;
            CardListScreen.box_frame = 0;
            CardListScreen.popup_darkness = 0;
            CardListScreen.popup_shown = 0;
            CardListScreen.text_drawn = 0;
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(0, 112);
            REG_WININ = WINCNT_ALL | WINCNT_BLD;
            REG_WINOUT = WINCNT_ALL;
            REG_DISPCNT |= DISPCNT_WIN0;
            FastClearMemory(CardListScreen.bg_maps[2], 0x380);
            FastClearMemory(BG_MAP(2), 0x380);
            CardListScreen.rows_blended = 0;
            SysState.vblank_callback = RunPopupOpening;
            DrawCardDescriptionPopup(&CardListData.lists[CardListData.active_list]
                                          .entries[CardListData.lists[CardListData.active_list].chosen]);
            break;
        case 1:
        case 2:
        case 3:
            if (SysState.vblank_callback == NULL) SysState.vblank_callback = RunPopupOpening;
            break;
        case 4:
            CardListQueue.box_moving = 0;
            CardListScreen.box_step = 0;
            CardListScreen.box_frame = 0;
            return 1;
    }
    return 0;
}
