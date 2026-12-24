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
s32 F_0808CC3C(void);
s32 CloseActivationSettings(s32 a);
void SetListRowHBlank(u16 on, u16 kind);
void F_080BA09C(void);
void F_080B986C(void);
void DrawCardListSprites(void);

/* then comes back to the list */
void ShowListCardSettings(void) {
    struct CardListHalf *half = &CardListData.unk_0[CardListData.unk_E188_15];
    u16 card;

    switch (CardListScreen.unk_1901) {
        case 0:
            if (CardListScreen.card_motion > 1) {
                DrawCardListSprites();
                return;
            }
            CardListScreen.unk_1818_0 = 0;
            if (!FadeOutCardList()) return;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            card = GetCardListCard(CardListData.unk_E188_15, half->unk_70C0_0);
            OpenActivationSettings(card, SaveData.cards[card - 1].unk_8, 0);
            SetCardMotion(0);
            CardListScreen.unk_1901 = 1;
            break;
        case 1:
            if (FadeInActivationSettings()) CardListScreen.unk_1901 = 2;
            break;
        case 2:
            if (F_0808CC3C()) CardListScreen.unk_1901 = 3;
            break;
        case 3:
            if (CloseActivationSettings(0)) {
                if (CardListScreen.unk_18D8_0) SetListRowHBlank(1, CardListScreen.unk_18DA);
                F_080BA09C();
                SetCardMotion(0);
                CardListScreen.unk_1901 = 4;
            }
            break;
        case 4:
            if (FadeInCardList()) {
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1818_1 = 0;
                SetCardMotion(5);
                F_080B986C();
                CardListQueue.menu_open = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            break;
    }
}
