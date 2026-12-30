#include "global.h"
#include "game/bg.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void ListBanlistCards(void);
void DrawTrunkCardName(s32 x, s32 y, struct CardListEntry *entry);
void LoadBanlistScreen(void);

s32 InitTrunkList(void) {
    FastClearMemory(&CardListData, sizeof CardListData);
    FastClearMemory(&CardListScreen, sizeof CardListScreen);
    ListBanlistCards();
    CardListScreen.draw_entry = DrawTrunkCardName;
    CardListScreen.vblank_callback = SysState.vblank_callback;
    SysState.vblank_callback = NULL;
    FastClearMemory(&TrunkScreen, sizeof TrunkScreen);
    CardListData.screen = LIST_SCREEN_TRUNK;
    TrunkScreen.step = LIST_MODE_CARDS;
    CardListData.lists[0].chosen = LIST_PLACE(CardListData.lists[0].groups[CardListData.lists[0].group][0]);
    LoadBanlistScreen();
    return 1;
}
