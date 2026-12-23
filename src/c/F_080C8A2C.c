#include "global.h"
#include "structs/SaveData.h"

s32 GetTimedDuelTier(u32);
u16 GetHighestOpenTimedDuelTier(void);

/* opens the timed duels of the tiers within reach */
void F_080C8A2C(void) {
    u16 tier = GetHighestOpenTimedDuelTier();
    s32 i;

    for (i = 0; i < 100; i++)
        if (GetTimedDuelTier(i) <= tier) SaveData.timed_duels[i].open = 1;
}
