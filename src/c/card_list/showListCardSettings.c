#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

s32 FadeOutCardList(void);
s32 FadeInCardList(void);
u16 GetCardListCard(u16 list, u32 entry);
void OpenActivationSettings(u16 card, u32 settings, u32);
void SetCardMotion(u32);
s32 FadeInActivationSettings(void);
s32 RunActivationSettings(void);
s32 CloseActivationSettings(s32 a);
void SetListRowHBlank(u16 on, u16 kind);
void LoadCardListScreen(void);
void DrawCardListCursor(void);
void DrawCardListSprites(void);

/* then comes back to the list */
void ShowListCardSettings(void) {
    struct CardListHalf *half = &CardListData.lists[CardListData.active_list];
    u16 card;

    switch (CardListScreen.box_step) {
        case 0:
            if (CardListScreen.card_motion > CARD_MOTION_SHOWN) {
                DrawCardListSprites();
                return;
            }
            CardListScreen.rows_blended = 0;
            if (!FadeOutCardList()) return;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            card = GetCardListCard(CardListData.active_list, half->chosen);
            OpenActivationSettings(card, SaveData.cards[card - 1].effect_flags, 0);
            SetCardMotion(CARD_MOTION_HIDDEN);
            CardListScreen.box_step = 1;
            break;
        case 1:
            if (FadeInActivationSettings()) CardListScreen.box_step = 2;
            break;
        case 2:
            if (RunActivationSettings()) CardListScreen.box_step = 3;
            break;
        case 3:
            if (CloseActivationSettings(0)) {
                if (CardListScreen.unk_18D8_0) SetListRowHBlank(1, CardListScreen.unk_18DA);
                LoadCardListScreen();
                SetCardMotion(CARD_MOTION_HIDDEN);
                CardListScreen.box_step = 4;
            }
            break;
        case 4:
            if (FadeInCardList()) {
                CardListScreen.box_step = 0;
                CardListScreen.mode = LIST_MODE_CARDS;
                SetCardMotion(CARD_MOTION_ENTER);
                DrawCardListCursor();
                CardListQueue.menu_open = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            break;
    }
}
