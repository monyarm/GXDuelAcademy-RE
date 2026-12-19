#include "global.h"
#include "structs/ScreenWork.h"

void LoadDataInWordChuncks(s32, s32, s32);
s32 CallFunctionBxR0(s32);
void F_080E592C(u16, s32);
void F_080E58B8(u16, s32);
void UpdateHeadChecksum(void);
void WriteSaveData(void);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 __bss_end[];
extern u8 D_097F3528[];
extern u8 UnkRam_02019D70[];
extern u8 SaveData[];

void F_080C89AC(u16 arg0);

void F_080C8A08(s32 arg0) {
    s32 dst;

    dst = ((u32)(arg0 << 0x10) >> 5) + (u32)&VRAM[0x4B40];
    LoadDataInWordChuncks((u32)&OBJ_VRAM[0x2000], dst, 0x800);
}

s32 F_080C86E0(void);

void F_080C7F80(u16 arg0, u16 arg1);
