#include "global.h"
#include "game/bg.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void F_080BF8FC(void);
void DrawTrunkCardName(s32 x, s32 y, struct CardListEntry *entry);
void F_080C1A1C(void);

/* prepares the trunk's list */
s32 InitTrunkList(void) {
    FastClearMemory(&CardListData, sizeof CardListData);
    FastClearMemory(&CardListScreen, sizeof CardListScreen);
    F_080BF8FC();
    CardListScreen.draw_entry = DrawTrunkCardName;
    CardListScreen.vblank_callback = SysState.vblank_callback;
    SysState.vblank_callback = NULL;
    FastClearMemory(&TrunkScreen, sizeof TrunkScreen);
    CardListData.unk_E188_11 = 6;
    TrunkScreen.step = 0;
    CardListData.unk_0[0].unk_70C0_0 =
        CardListData.unk_0[0].unk_12E8[CardListData.unk_0[0].unk_70C0_12][0] & 0xFFF;
    F_080C1A1C();
    return 1;
}
