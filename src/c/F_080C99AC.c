#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080C98CC(u16, u16, u16);
void AddOamEntry(u32, u16, s16);
void FastClearMemory(void *, s32);
s32 F_0807A050(u32);
u16 F_080E6B7C(void);

extern u8 BaseMemoryAddr[];
extern u8 TimedDuelScreen_[] asm("TimedDuelScreen");

void F_080C99FC(u16 arg0, u16 arg1);

void F_080C99AC(u16 arg0, s32 arg1) {
    s32 temp;
    u16 off;
    s32 i;
    u32 y;

    i = 0;
    y = 0x220000;
    do {
        off = 0;
        if (arg1 != i) {
            temp = (5 - i) * 8;
            if ((s32)arg0 > temp) {
                off = (arg0 - temp) * 0xC;
            }
        }
        if ((u32)off <= 0xEF) {
            F_080C98CC((u16)(off + 0xB8), y >> 0x10, i);
        }
        y += 0x180000;
        i += 1;
    } while (i <= 4);
}

void F_080C8A68(void);

void F_080C8A2C(void);
