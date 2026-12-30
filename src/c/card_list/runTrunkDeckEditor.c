#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
#include "structs/TrunkScreen.h"

s32 FadeOutDuelCardList(void);
s32 FadeInDuelCardList(void);
s32 OpenDeckEditor(u32 limits_checked);
s32 RunDeckEditorSteps(void);
s32 CloseCardList(void);
void ListBanlistCards(void);
void DrawTrunkCardName(s32 x, s32 y, struct CardListEntry *entry);
void LoadBanlistScreen(void);
void SetCardMotion(CardMotion16);
void DrawTrunkSprites(void);

/* the deck editor, then back to where the trunk's list was scrolled to: both use the same memory */
void RunTrunkDeckEditor(void) {
    struct CardListHalf *list = &CardListData.lists[0];

    switch (TrunkScreen.box_step) {
        case 0:
            CardListScreen.rows_blended = 0;
            if (FadeOutDuelCardList()) {
                REG_IME = 0;
                REG_IE &= ~IE_HBLANK;
                REG_IME = 1;
                TrunkScreen.detail_shown = 1;
                TrunkScreen.saved_group = list->group;
                TrunkScreen.saved_scroll_top = ACTIVE_SCROLL.top;
                TrunkScreen.saved_scroll_cursor = ACTIVE_SCROLL.cursor;
                OpenDeckEditor(0);
                TrunkScreen.box_step = 2;
            }
            break;
        case 2:
            if (RunDeckEditorSteps()) {
                TrunkScreen.box_step = 4;
                CloseCardList();
                FastClearMemory(&CardListData, sizeof CardListData);
                FastClearMemory(&CardListScreen, sizeof CardListScreen);
                ListBanlistCards();
                CardListScreen.draw_entry = DrawTrunkCardName;
                CardListData.screen = LIST_SCREEN_TRUNK;
                list->group = TrunkScreen.saved_group;
                ACTIVE_SCROLL.top = TrunkScreen.saved_scroll_top;
                ACTIVE_SCROLL.cursor = TrunkScreen.saved_scroll_cursor;
                list->chosen = LIST_PLACE(list->groups[list->group][ACTIVE_ENTRY]);
                LoadBanlistScreen();
                SetCardMotion(CARD_MOTION_HIDDEN);
                TrunkScreen.box_step = 4;
            }
            break;
        case 4:
            if (FadeInDuelCardList()) {
                SetCardMotion(CARD_MOTION_ENTER);
                TrunkScreen.box_step = 0;
                TrunkScreen.detail_shown = 0;
                TrunkScreen.step = LIST_MODE_CARDS;
            } else DrawTrunkSprites();
            break;
    }
}
