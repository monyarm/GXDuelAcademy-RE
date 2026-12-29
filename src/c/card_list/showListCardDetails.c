#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"

extern u8 CardListSprites[];
s32 FadeInCardList(void);
s32 FadeOutCardList(void);
void DrawCardListSprites(void);
void DrawCardListCursor(void);
void OpenCardDetailScreen(u32 card, u32 frames_left, void *sprites, void *text_canvas);
u16 RunCardDetailScreen(void);
void ShowTokenAt(u32 location);
void SetListRowHBlank(u32 on, u32 name_width);
void LoadDuelCardList(void);
void LoadCardListScreen(void);
void SetCardMotion(enum CardMotion motion);

void ShowListCardDetails(void) {
    struct CardListEntry *entry = &ACTIVE_LIST.entries[ACTIVE_LIST.chosen];

    switch (CardListScreen.box_step) {
        case 0:
            if (CHOSEN_CARD_MOVES) {
                DrawCardListSprites();
                break;
            }
            CardListScreen.rows_blended = 0;
            if (!FadeOutCardList()) break;
            entry = &ACTIVE_LIST.entries[ACTIVE_LIST.chosen];
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            OpenCardDetailScreen(entry->card, 0, CardListSprites, &ScreenWork);
            if (CardListData.screen == LIST_SCREEN_DUEL) ShowTokenAt(entry->location);
            SetCardMotion(CARD_MOTION_HIDDEN);
            CardListScreen.box_step = 2;
            break;
        case 2:
            if (!RunCardDetailScreen()) break;
            if (CardListScreen.name_scrolls) SetListRowHBlank(1, CardListScreen.name_width);
            if (CardListData.screen == LIST_SCREEN_DUEL) LoadDuelCardList();
            else LoadCardListScreen();
            SetCardMotion(CARD_MOTION_HIDDEN);
            CardListScreen.box_step = 3;
            break;
        case 3:
            if (!FadeInCardList()) break;
            CardListScreen.box_step = 0;
            CardListScreen.mode = LIST_MODE_CARDS;
            SetCardMotion(CARD_MOTION_ENTER);
            DrawCardListCursor();
            SET_LIST_DIALOG_OPEN(0);
            break;
    }
}
