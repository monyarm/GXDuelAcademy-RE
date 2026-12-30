#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"

s32 FadeOutOpenedPack(void);
u16 GetCardListCard(u16 list, u32 entry);
void OpenActivationSettings(u16 card, u32 settings);
void SetCardMotion(enum CardMotion);
s32 FadeInActivationSettings(void);
s32 RunActivationSettings(void);
s32 CloseActivationSettings(s32 a);
void SetListRowHBlank(u16 on, u16 name_width);
void LoadOpenedCardListGraphics(void);
s32 FadeInOpenedPack(void);
void DarkenOtherRows(void);
void DrawPackOpeningList(void);

void RunOpenedCardSettings(void) {
    struct CardListData *data = &CardListData;
    u16 card;

    switch (PackOpening.card_action_step) {
        case 0:
            if (CardListScreen.card_motion > CARD_MOTION_SHOWN) return;
            CardListScreen.rows_blended = 0;
            if (!FadeOutOpenedPack()) return;
            REG_IME = 0;
            REG_IE &= ~2;
            REG_IME = 1;
            card = GetCardListCard(0, data->lists[0].chosen);
            OpenActivationSettings(card, SaveData.cards[card - 1].effect_flags);
            SetCardMotion(CARD_MOTION_HIDDEN);
            PackOpening.settings_open = 1;
            PackOpening.card_action_step = 1;
            break;
        case 1:
            if (FadeInActivationSettings()) PackOpening.card_action_step = 2;
            break;
        case 2:
            if (RunActivationSettings()) PackOpening.card_action_step = 3;
            break;
        case 3:
            if (CloseActivationSettings(0)) {
                if (CardListScreen.name_scrolls) SetListRowHBlank(1, CardListScreen.name_width);
                LoadOpenedCardListGraphics();
                SetCardMotion(CARD_MOTION_HIDDEN);
                PackOpening.card_action_step = 4;
            }
            break;
        case 4:
            if (FadeInOpenedPack()) {
                DarkenOtherRows();
                CardListScreen.rows_blended = 1;
                SetCardMotion(CARD_MOTION_ENTER);
                PackOpening.card_action_step = 0;
                PackOpening.settings_open = 0;
                PackOpening.mode = LIST_MODE_CARDS;
            } else {
                DrawPackOpeningList();
            }
            break;
    }
}
