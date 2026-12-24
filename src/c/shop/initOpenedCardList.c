#include "global.h"
#include "packs.h"
#include "game/bg.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void SortOpenedCards(void);
void SetCollectedPercents(void);
s32 CountPacksToOpen(void);
u32 GetNextPackInBasket(u16 pack);
void ListOpenedCards(void);
void F_080D55B8(void);
void DrawPackCardName(s32 x, s32 y, struct CardListEntry *entry);
void F_080D4C44(u32);

s32 InitOpenedCardList(void) {
    FastClearMemory(&CardListData, sizeof CardListData);
    FastClearMemory(&CardListScreen, sizeof CardListScreen);
    CardListScreen.vblank_callback = SysState.vblank_callback;
    SysState.vblank_callback = NULL;
    SortOpenedCards();
    SetCollectedPercents();
    if (CountPacksToOpen() <= 1) PackOpening.unk_17A4_0 = 1;
    PackOpening.pack = GetNextPackInBasket(PACK_COUNT - 1);
    ListOpenedCards();
    CardListScreen.draw_entry = DrawPackCardName;
    CardListScreen.draw_empty_text = F_080D4C44;
    CardListData.screen = LIST_SCREEN_OPENED_CARDS;
    PackOpening.unk_17A4_9 = 1;
    F_080D55B8();
    return 1;
}
