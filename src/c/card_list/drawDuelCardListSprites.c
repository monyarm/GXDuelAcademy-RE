#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"

void DrawChosenColumnName(void);
void F_080B0FB4(void);
void DrawOpenSortBox(void);
void DrawListScrollPointer(u32 entry, u32 count);
void F_080B6710(void);
void DrawListScrollArrows(u32 top, u32 cursor, u16 count);
void F_080861E8(u16 seconds);
void DrawCardListBase(void);

/* by what the list is doing */
void DrawDuelCardListSprites(void) {
    switch (CardListScreen.unk_1818_1) {
        case 1:
            DrawChosenColumnName();
            break;
        case 2:
            F_080B0FB4();
            break;
        case 4:
            DrawOpenSortBox();
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.unk_18EC,
                                  CardListData.lists[CardListData.active_list]
                                      .group_counts[CardListData.lists[CardListData.active_list].group]);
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
                    DrawListScrollArrows(CardListScreen.scroll[0].top, CardListScreen.scroll[0].cursor,
                                         CardListData.lists[0].count);
                }
                break;
        }
    }
    F_080861E8(Duelist[0].timer);
    DrawCardListBase();
}
