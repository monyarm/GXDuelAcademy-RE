#include "global.h"
#include "structs/TimedDuelScreen.h"

s32 F_0807A050(u32);
u16 F_080E6B7C(void);

extern u8 SaveData[];

void F_080C8A2C(void) {
    s32 i;
    u16 lim;
    u8 *base;

    lim = F_080E6B7C();
    i = 0;
    base = SaveData;
    do {
        if (F_0807A050(i) <= (s32)lim) {
            base[0x5E44 + i * 4] = 1 | base[0x5E44 + i * 4];
        }
        i += 1;
    } while (i <= 0x63);
}
