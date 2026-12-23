#include "global.h"
#include "structs/SaveData.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
s32 F_0807A050(u32 duel);

/* counts the timed duels won per tier */
void F_080C8A68(void) {
    s32 i;

    FastClearMemory(TIMED_DUEL_SELECT->won, sizeof(TIMED_DUEL_SELECT->won));
    for (i = 0; i < 100; i++)
        if (SaveData.timed_duels[i].won) TIMED_DUEL_SELECT->won[F_0807A050(i) - 1]++;
}
