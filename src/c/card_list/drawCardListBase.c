#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void F_080AE0F8(u16 on);
void PulsePaletteColor(u32, u32, u32);
void F_080B86A8(u32);
void DrawColumnCounts(void);
void F_080B8634(void);
void F_080B8548(void);
void F_080B8BA8(void);
void F_080ADC6C(void);
void F_080AC0F4(u16 row);
void F_080B3850(u16 rows);
void DrawListCursor(u16 index);
u32 GetCardListCard(u32 list, u32 entry);

/* what every step of the card list has, then the cursor over the entry, a tab or a deck's name */
void DrawCardListBase(void) {
    s32 cursor_shown;

    F_080AE0F8(SysState.vblank_count >> 4);
    PulsePaletteColor(1, 10, SysState.vblank_count >> 2);
    if (!CardListScreen.unk_180C_0) F_080B86A8(CardListScreen.unk_1818_1 == 1 ? 1 : 0);
    DrawColumnCounts();
    F_080B8634();
    F_080B8548();
    F_080B8BA8();
    F_080ADC6C();
    cursor_shown = 0;
    switch (CardListScreen.unk_1818_1) {
        case 0:
        case 2:
        case 4:
        case 5:
            if (CardListScreen.unk_1822_6) {
                F_080AC0F4(CardListScreen.deck);
                break;
            }
            if (!GetCardListCard(CardListData.unk_E188_15,
                                 CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_0)) {
                F_080B3850(2);
                break;
            }
            if (!CardListScreen.text_box_shown) cursor_shown = 1;
            break;
        case 9:
            F_080B3850(2);
            break;
    }
    if (cursor_shown) {
        switch (CardListScreen.scroll[CardListData.unk_E188_15].unk_0_5) {
            case 0:
                F_080B3850(CardListScreen.scroll[CardListData.unk_E188_15].cursor);
                break;
            case 1:
                DrawListCursor(CardListScreen.scroll[CardListData.unk_E188_15].cursor);
                break;
        }
    }
}
