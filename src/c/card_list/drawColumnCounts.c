#include "global.h"
#include "structs/TextState.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
extern const u16 deck_edit_card_columns[] asm("deck_edit_columns+4");
u16 F_080B8454(void);
void DrawSmallNumber(u32 x, u32 y, u32 number);

/* draws the number of cards under each column of the deck editor */
void DrawColumnCounts(void) {
    struct CardListHalf *list = &CardListData.unk_0[CardListData.unk_E188_15];
    u16 *counts = list->unk_12C0;
    s32 low = 4, columns = 10, i;

    if (CardListScreen.unk_180C_0) return;
    if (CardListData.unk_E188_11 == 3 || list->unk_70BC_0 == 1) counts = list->unk_12D4;
    if (F_080B8454()) {
        low = (u16)(columns - 1);
        columns = 7;
    }
    for (i = 0; i < columns; i++)
        DrawSmallNumber(deck_edit_card_columns[i] + 11, i < low ? 22 : 19, counts[i]);
}
