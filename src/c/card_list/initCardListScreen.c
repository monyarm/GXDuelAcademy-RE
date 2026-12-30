#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/DuelState.h"

void ClearChosenEntries(void);
void SortCardList(u16 half);
void DrawListEntryName(s32 x, s32 y, struct CardListEntry *entry);
void DrawNoCardsMessage(u32 list);
void SetCardMotion(enum CardMotion);

/* prepares the card list screen: of which kind, and how many cards are to be chosen into `chosen` */
void InitCardListScreen(u16 screen, u16 required, struct CardListEntry *chosen, u16 kind) {
    s32 i;

    if (screen == 0) {
        FastClearMemory(&CardListScreen, sizeof(CardListScreen));
        FastClearMemory(&CardListParams, sizeof(CardListParams));
        CardListParams.required_count = required;
        CardListParams.chosen_entries = chosen;
        if (chosen == NULL) CardListParams.required_count = 0;
        ClearChosenEntries();
        CardListParams.purpose = LIST_KIND_PURPOSE(kind);
        CardListParams.pile = LIST_KIND_PILE(kind);
        SortCardList(0);
        for (i = 0; i < CARD_GROUPS; i++) CardListData.lists[0].group_orders[i] = SORT_BY_LIST_ORDER;
    }
    FastClearMemory(&CardListQueue, 8);
    DuelState.looking_at_field = 0;
    CardListData.screen = LIST_SCREEN_DUEL;
    CardListData.lists[0].source = CARD_LIST_DUEL;
    CardListData.lists[1].source = CARD_LIST_OTHER;
    CardListScreen.draw_entry = (void *)DrawListEntryName;
    CardListScreen.draw_empty_text = DrawNoCardsMessage;
    if (CardListParams.purpose == LIST_PUT_IN_ORDER) {
        SetCardMotion(CARD_MOTION_ENTER);
        CardListScreen.no_groups = 1;
        CardListScreen.mode = LIST_MODE_CARDS;
    } else {
        SetCardMotion(CARD_MOTION_LEAVE);
        CardListScreen.mode = LIST_MODE_GROUPS;
    }
}
