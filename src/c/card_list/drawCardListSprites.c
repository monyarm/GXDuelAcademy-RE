#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenColumnName(void);
void F_080B0FB4(void);
void DrawSortKeyBox(void);
void DrawOpenSortBox(void);
void DrawListScrollPointer(u32 entry, u32 count);
void F_080AC0F4(u16 row);
void F_080B6710(void);
void DrawCardListBase(void);

/* those of the open box or the scroll bar, then the cursor */
void DrawCardListSprites(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            DrawChosenColumnName();
            break;
        case 2:
            F_080B0FB4();
            break;
        case 5:
            DrawSortKeyBox();
            break;
        case 4:
            DrawOpenSortBox();
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.unk_18EC,
                                  CardListData.unk_0[CardListData.unk_E188_15]
                                      .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12]);
            break;
        case 11:
        case 13:
        case 14:
            F_080AC0F4(CardListScreen.deck);
            break;
        case 7:
            if (CardListScreen.unk_18E4_1) F_080B6710();
            break;
    }
    DrawCardListBase();
}
