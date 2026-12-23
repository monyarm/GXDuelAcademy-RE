#include "global.h"
#include "structs/SaveData.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
s32 GetTimedDuelTier(u32 duel);

/* counts the timed duels won per tier */
void CountTimedDuelsWon(void) {
    s32 i;

    FastClearMemory(TIMED_DUEL_SELECT->won, sizeof(TIMED_DUEL_SELECT->won));
    for (i = 0; i < 100; i++)
        if (SaveData.timed_duels[i].won) TIMED_DUEL_SELECT->won[GetTimedDuelTier(i) - 1]++;
}
