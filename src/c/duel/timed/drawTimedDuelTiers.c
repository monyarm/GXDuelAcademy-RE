#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelCounts(u32, u32);
void PulsePaletteColor(u32, u32, u32);
void DrawTimedDuelTierCursor(u32);
void DrawTimedDuelTierBars(u32, u32);

void DrawTimedDuelTiers(u16 open) {
    u16 left = 0;

    if (open == 0) left = 60 - TIMED_DUEL_SELECT->slide;
    DrawTimedDuelCounts(left, TIMED_DUEL_SELECT->chosen_tier);
    if (open) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawTimedDuelTierCursor(TIMED_DUEL_SELECT->chosen_tier);
    }
    DrawTimedDuelTierBars(left, TIMED_DUEL_SELECT->chosen_tier);
}
