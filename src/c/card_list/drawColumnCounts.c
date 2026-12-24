#include "global.h"
#include "structs/DeckEditBox.h"
#include "structs/TextState.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
u16 HasFusionGroups(void);
void DrawSmallNumber(u32 x, u32 y, u32 number);

/* draws the number of cards under each column of the deck editor */
void DrawColumnCounts(void) {
    struct CardListHalf *list = &CardListData.lists[CardListData.active_list];
    u16 *counts = list->group_counts;
    s32 low = 4, columns = 10, i;

    if (CardListScreen.unk_180C_0) return;
    if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR || list->source == CARD_LIST_DECK)
        counts = list->group_card_counts;
    if (HasFusionGroups()) {
        low = (u16)(columns - 1);
        columns = 7;
    }
    for (i = 0; i < columns; i++)
        DrawSmallNumber(deck_edit_card_columns[i] + 11, i < low ? 22 : 19, counts[i]);
}
