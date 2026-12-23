#include "global.h"
#include "structs/SaveData.h"

s32 F_0807A050(u32);
u16 F_080E6B7C(void);

/* opens the timed duels of the tiers within reach */
void F_080C8A2C(void) {
    u16 tier = F_080E6B7C();
    s32 i;

    for (i = 0; i < 100; i++)
        if (F_0807A050(i) <= tier) SaveData.timed_duels[i].open = 1;
}
