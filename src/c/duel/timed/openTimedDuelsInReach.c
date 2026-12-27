#include "global.h"
#include "structs/SaveData.h"

s32 GetTimedDuelTier(u32);
u16 GetHighestOpenTimedDuelTier(void);

void OpenTimedDuelsInReach(void) {
    u16 tier = GetHighestOpenTimedDuelTier();
    s32 i;

    for (i = 0; i < TIMED_DUEL_COUNT; i++)
        if (GetTimedDuelTier(i) <= tier) SaveData.timed_duels[i].open = 1;
}
