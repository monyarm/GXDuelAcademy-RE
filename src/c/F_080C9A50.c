#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void F_080C99AC(u32, u32);
void PulsePaletteColor(u32, u32, u32);
void DrawTimedDuelTierCursor(u32);
void F_080C95EC(u32, u32);

void F_080C9A50(u16 open) {
    u16 left = 0;

    if (open == 0) left = 60 - TIMED_DUEL_SELECT->slide;
    F_080C99AC(left, TIMED_DUEL_SELECT->chosen_tier);
    if (open) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawTimedDuelTierCursor(TIMED_DUEL_SELECT->chosen_tier);
    }
    F_080C95EC(left, TIMED_DUEL_SELECT->chosen_tier);
}
