#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"

void F_080B8AA4(void);
void F_080B0FB4(void);
void DrawOpenSortBox(void);
void DrawListScrollPointer(u32 entry, u32 count);
void F_080B6710(void);
void F_08086374(u32 top, u32 cursor, u16 count);
void F_080861E8(u16 seconds);
void DrawCardListBase(void);

/* draws the sprites of a duel's card list, by what the list is doing */
void DrawDuelCardListSprites(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            F_080B8AA4();
            break;
        case 2:
            F_080B0FB4();
            break;
        case 4:
            DrawOpenSortBox();
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.unk_18EC,
                                  CardListData.unk_0[CardListData.unk_E188_15]
                                      .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12]);
            break;
        case 7:
            if (CardListScreen.unk_18E4_1) F_080B6710();
            break;
    }
    /* asked twice: once, old_agbcc shifts the field out instead of masking it */
    if (CardListParams.unk_8_0 == 7 && CardListParams.unk_8_0 == 7) {
        switch (CardListScreen.unk_1818_1) {
            case 0:
            case 2:
            case 4:
            case 5:
                if (!CardListScreen.text_box_shown) {
                    F_08086374(CardListScreen.scroll[0].top, CardListScreen.scroll[0].cursor,
                               CardListData.unk_0[0].count);
                }
                break;
        }
    }
    F_080861E8(Duelist[0].timer);
    DrawCardListBase();
}
