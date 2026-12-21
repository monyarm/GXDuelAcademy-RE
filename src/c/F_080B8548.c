#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

extern u8 CardListScreen_[] asm("CardListScreen");
extern u8 CardListData_[] asm("CardListData");

void AddOamEntry(u32 a, u32 b, u32 c);

void F_080B8548(void) {
    if ((CardListScreen_[0x180C] & 1) == 0) {
        AddOamEntry(0x001000C8, 0x40, 0x00002AD6);
    }
}
