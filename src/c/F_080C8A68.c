#include "global.h"
#include "structs/TimedDuelScreen.h"

void F_080C98CC(u16, u16, u16);
void AddOamEntry(u32, u16, u16, u32);
void FastClearMemory(void *, s32);
s32 F_0807A050(u32);

struct TimedDuelScreen_
{
    u16 counts[5];
    u8 pad[0x4C - 10];
};
extern struct TimedDuelScreen_ TimedDuelScreen_ asm("TimedDuelScreen");
extern u8 BaseMemoryAddr[];

void F_080C99FC(u16 arg0, u16 arg1);

void F_080C8A68(void) {
    s32 i;
    u8 *base;

    FastClearMemory(&TimedDuelScreen_, 0xA);
    i = 0;
    base = BaseMemoryAddr;
    do {
        if ((s32)(base[0x5E44 + i * 4] << 0x1E) < 0) {
            TimedDuelScreen_.counts[F_0807A050(i) - 1] += 1;
        }
        i += 1;
    } while (i <= 0x63);
}
