#include "global.h"
#include "game/bg.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[3];
    u8 unk_3_0:4;
    u16 unk_3_4:8 __attribute__((packed));
    u16 unk_4_4:12;
    u8 unk_6[2];
} UnkRam_02019DA8;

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
    FastClearMemory(&UnkRam_02019DA8, sizeof UnkRam_02019DA8);
    CardListData.unk_E188_11 = 6;
    UnkRam_02019DA8.unk_3_4 = 0;
    CardListData.unk_0[0].unk_70C0_0 =
        CardListData.unk_0[0].unk_12E8[CardListData.unk_0[0].unk_70C0_12][0] & 0xFFF;
    F_080C1A1C();
    return 1;
}
