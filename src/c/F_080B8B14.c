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

void F_080B8548(void);

u16 F_080B7B84(void);

void F_080B8B14(void) {
    u16 *pal = (u16 *)0x05000000;

    LoadDataInWordChuncks(pal, ui_system_debug_font_pal, 0x20);
    pal[10] = 0x7FFF;
    pal[11] = 0;
    pal[13] = 0x5294;
    pal[14] = 0x7C00;
    pal[15] = 0x1F;
    pal[2] = 0;
    pal[3] = 0;
    pal[4] = 0;
}
