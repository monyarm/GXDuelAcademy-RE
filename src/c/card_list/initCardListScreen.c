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
void F_080B2F24(u32 list);
void SetCardMotion(u32);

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
        CardListParams.unk_8_0 = kind & 0x7FF;
        CardListParams.unk_8_12 = kind >> 11;
        SortCardList(0);
        for (i = 0; i < 10; i++) CardListData.unk_0[0].unk_70A8[i] = 10;
    }
    FastClearMemory(&CardListQueue, 8);
    DuelState.unk_1C_29 = 0;
    CardListData.unk_E188_11 = 5;
    CardListData.unk_0[0].unk_70BC_0 = 4;
    CardListData.unk_0[1].unk_70BC_0 = 5;
    CardListScreen.draw_entry = (void *)DrawListEntryName;
    CardListScreen.unk_1814 = F_080B2F24;
    if (CardListParams.unk_8_0 == 7) {
        SetCardMotion(5);
        CardListScreen.unk_180C_0 = 1;
        CardListScreen.unk_1818_1 = 0;
    } else {
        SetCardMotion(4);
        CardListScreen.unk_1818_1 = 1;
    }
}
