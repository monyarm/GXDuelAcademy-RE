#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

s32 F_080B06CC(void);
s32 F_080B056C(void);
u16 GetCardListCard(u16 list, u32 entry);
void F_0808C658(u16 card, u32 settings, u32);
void F_080B8B58(u32);
s32 F_0808CBF4(void);
s32 F_0808CC3C(void);
s32 CloseActivationSettings(s32 a);
void F_080AF4E8(u16 on, u16 kind);
void F_080BA09C(void);
void F_080B986C(void);
void DrawCardListSprites(void);

/* shows the activation settings of the chosen card and comes back to the list */
void ShowListCardSettings(void) {
    struct CardListHalf *half = &CardListData.unk_0[CardListData.unk_E188_15];
    u16 card;

    switch (CardListScreen.unk_1901) {
        case 0:
            if (CardListScreen.unk_18DE > 1) {
                DrawCardListSprites();
                return;
            }
            CardListScreen.unk_1818_0 = 0;
            if (!F_080B06CC()) return;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            card = GetCardListCard(CardListData.unk_E188_15, half->unk_70C0_0);
            F_0808C658(card, SaveData.cards[card - 1].unk_8, 0);
            F_080B8B58(0);
            CardListScreen.unk_1901 = 1;
            break;
        case 1:
            if (F_0808CBF4()) CardListScreen.unk_1901 = 2;
            break;
        case 2:
            if (F_0808CC3C()) CardListScreen.unk_1901 = 3;
            break;
        case 3:
            if (CloseActivationSettings(0)) {
                if (CardListScreen.unk_18D8_0) F_080AF4E8(1, CardListScreen.unk_18DA);
                F_080BA09C();
                F_080B8B58(0);
                CardListScreen.unk_1901 = 4;
            }
            break;
        case 4:
            if (F_080B056C()) {
                CardListScreen.unk_1901 = 0;
                CardListScreen.unk_1818_1 = 0;
                F_080B8B58(5);
                F_080B986C();
                CardListQueue.unk_0_1 = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            break;
    }
}
