#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern u8 UnkRam_0203B520[];

void FastClearMemory(void *dst, s32 size);
void F_080AD5E4(s32 x, s32 y, struct CardListEntry *entry);
void F_080B2F24(u32);

void F_080B01AC(void) {
    FastClearMemory(&CardListData, sizeof(CardListData));
    FastClearMemory(&CardListScreen, sizeof(CardListScreen));
    FastClearMemory(UnkRam_0203B520, 8);
    CardListScreen.unk_1800 = SysState.unk_1E4;
    SysState.unk_1E4 = 0;
    CardListScreen.unk_1818_1 = 1;
    CardListScreen.draw_entry = F_080AD5E4;
    CardListScreen.unk_1814 = F_080B2F24;
}
