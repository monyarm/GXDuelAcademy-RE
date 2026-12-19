#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080C98CC(u16, u16, u16);
void AddOamEntry(u32, u16, u16);
void FastClearMemory(void *, s32);
s32 F_0807A050(u32);
u16 F_080E6B7C(void);

struct TimedDuelScreen_
{
    u8 unk[0x4C];
};
extern struct TimedDuelScreen_ TimedDuelScreen_ asm("TimedDuelScreen");
extern u8 BaseMemoryAddr[];

void F_080C99FC(u16 arg0, u16 arg1);

void F_080C8A68(void);

void F_080C8A2C(void) {
    s32 i;
    u16 lim;
    u8 *base;

    lim = F_080E6B7C();
    i = 0;
    base = BaseMemoryAddr;
    do {
        if (F_0807A050(i) <= (s32)lim) {
            base[0x5E44 + i * 4] = 1 | base[0x5E44 + i * 4];
        }
        i += 1;
    } while (i <= 0x63);
}
