#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

extern u32 __bss_end[];
extern u8 CardListScreen_[] asm("CardListScreen");
extern u8 CardListData_[] asm("CardListData");
extern u8 ui_system_debug_font_pal[];

void AddOamEntry(u32 a, u32 b, u32 c);
s32 __modsi3(s32 a, s32 b);
void LoadDataInWordChuncks(void *dst, void *src, s32 size);

s32 F_080B811C(void);

void F_080B8548(void) {
    if ((CardListScreen_[0x180C] & 1) == 0) {
        AddOamEntry(0x001000C8, 0x40, 0x00002AD6);
    }
}

u16 F_080B7B84(void);

void F_080B8B14(void);
