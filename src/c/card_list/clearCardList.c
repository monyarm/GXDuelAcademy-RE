#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
void DrawListCardName(s32 x, s32 y, struct CardListEntry *entry);
void DrawNoCardsMessage(u32);

void ClearCardList(void) {
    FastClearMemory(&CardListData, sizeof(CardListData));
    FastClearMemory(&CardListScreen, sizeof(CardListScreen));
    FastClearMemory(&CardListQueue, 8);
    CardListScreen.vblank_callback = SysState.vblank_callback;
    SysState.vblank_callback = NULL;
    CardListScreen.mode = LIST_MODE_GROUPS;
    CardListScreen.draw_entry = DrawListCardName;
    CardListScreen.draw_empty_text = DrawNoCardsMessage;
}
