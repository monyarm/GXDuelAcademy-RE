#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"

s32 F_080D1958(void);
u16 GetCardListCard(u16 list, u32 entry);
void F_0808C658(u16 card, u32 settings);
void F_080B8B58(u32);
s32 F_0808CBF4(void);
s32 F_0808CC3C(void);
s32 CloseActivationSettings(s32 a);
void F_080AF4E8(u16 on, u16 kind);
void F_080D55B8(void);
s32 F_080D177C(void);
void F_080D4984(void);
void DrawPackOpeningList(void);

/* shows the activation settings of the chosen opened card and comes back */
void F_080D4374(void) {
    struct CardListData *data = &CardListData;
    u16 card;

    switch (PackOpening.unk_17AC) {
        case 0:
            if (CardListScreen.unk_18DE > 1) return;
            CardListScreen.unk_1818_0 = 0;
            if (!F_080D1958()) return;
            REG_IME = 0;
            REG_IE &= ~2;
            REG_IME = 1;
            card = GetCardListCard(0, data->unk_0[0].unk_70C0_0);
            F_0808C658(card, SaveData.cards[card - 1].unk_8);
            F_080B8B58(0);
            PackOpening.unk_17A4_8 = 1;
            PackOpening.unk_17AC = 1;
            break;
        case 1:
            if (F_0808CBF4()) PackOpening.unk_17AC = 2;
            break;
        case 2:
            if (F_0808CC3C()) PackOpening.unk_17AC = 3;
            break;
        case 3:
            if (CloseActivationSettings(0)) {
                if (CardListScreen.unk_18D8_0) F_080AF4E8(1, CardListScreen.unk_18DA);
                F_080D55B8();
                F_080B8B58(0);
                PackOpening.unk_17AC = 4;
            }
            break;
        case 4:
            if (F_080D177C()) {
                F_080D4984();
                CardListScreen.unk_1818_0 = 1;
                F_080B8B58(5);
                PackOpening.unk_17AC = 0;
                PackOpening.unk_17A4_8 = 0;
                PackOpening.unk_17A4_9 = 0;
            } else {
                DrawPackOpeningList();
            }
            break;
    }
}
