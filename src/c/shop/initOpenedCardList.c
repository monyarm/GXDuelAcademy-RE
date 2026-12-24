#include "global.h"
#include "packs.h"
#include "game/bg.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void SortOpenedCards(void);
void F_080D2914(void);
s32 F_080D2550(void);
u32 GetNextPackInBasket(u16 pack);
void ListOpenedCards(void);
void F_080D55B8(void);
void DrawPackCardName(s32 x, s32 y, struct CardListEntry *entry);
void F_080D4C44(u32);

/* prepares the list of the opened packs' cards */
s32 InitOpenedCardList(void) {
    FastClearMemory(&CardListData, sizeof CardListData);
    FastClearMemory(&CardListScreen, sizeof CardListScreen);
    CardListScreen.vblank_callback = SysState.vblank_callback;
    SysState.vblank_callback = NULL;
    SortOpenedCards();
    F_080D2914();
    if (F_080D2550() <= 1) PackOpening.unk_17A4_0 = 1;
    PackOpening.pack = GetNextPackInBasket(PACK_COUNT - 1);
    ListOpenedCards();
    CardListScreen.draw_entry = DrawPackCardName;
    CardListScreen.unk_1814 = F_080D4C44;
    CardListData.unk_E188_11 = 7;
    PackOpening.unk_17A4_9 = 1;
    F_080D55B8();
    return 1;
}
