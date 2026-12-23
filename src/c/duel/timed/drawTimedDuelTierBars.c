#include "global.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelTierBar(u16 x, u16 y, u16 tier);

/* the bars of the five tiers sliding out to the right, the lowest first; the chosen one stays */
void DrawTimedDuelTierBars(u16 time, s32 chosen) {
    s32 row;

    for (row = 0; row < 5; row++) {
        u16 x = 0;

        if (chosen != row && time > (5 - row) * 8) x = (time - (5 - row) * 8) * 12;
        if (x < 240) DrawTimedDuelTierBar(x, row * 24 + 24, row);
    }
}
