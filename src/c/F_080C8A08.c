#include "global.h"
#include "structs/ScreenWork.h"

void LoadDataInWordChuncks(s32, s32, s32);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 __bss_end[];
extern u8 D_097F3528[];
extern u8 UnkRam_02019D70[];
extern u8 SaveData[];

void F_080C8A08(s32 arg0) {
    s32 dst;

    dst = ((u32)(arg0 << 0x10) >> 5) + (u32)&VRAM[0x4B40];
    LoadDataInWordChuncks((u32)&OBJ_VRAM[0x2000], dst, 0x800);
}
