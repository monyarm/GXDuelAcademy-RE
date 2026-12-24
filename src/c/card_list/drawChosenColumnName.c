#include "global.h"
#include "structs/CardListData.h"
#include "structs/DeckEditBox.h"

u16 F_080B8454(void);
void DrawNameBubble(u32 kind, u32 name, u32 position);

/* its name over the chosen column */
void DrawChosenColumnName(void) {
    struct CardListHalf *list = &CardListData.unk_0[CardListData.unk_E188_15];
    s32 name = list->unk_70C0_12;

    if (F_080B8454()) {
        switch (name) {
            case 4:
            case 5:
            case 6:
                name += 6;
                break;
        }
    }
    DrawNameBubble(0, name, (deck_edit_card_columns[list->unk_70C0_12] + 6) | 36 << 16);
}
