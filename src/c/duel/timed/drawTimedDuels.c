#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelTierTitle(u32 x, u32 duelist);
void DrawTimedDuelTierBar(u32 a, u32 b, u32 duelist);
void DrawTimedDuelCursor(u32 a);
void DrawTimedDuelMedals(u32 duelist, u32 frame);
void PulsePaletteColor(u16 palette, u16 color, u16 time);

void DrawTimedDuels(u16 chosen) {
    u16 frame = 0;

    if (chosen == 0) frame = 60 - TIMED_DUEL_SELECT->slide;
    DrawTimedDuelTierTitle(12, TIMED_DUEL_SELECT->chosen_tier);
    DrawTimedDuelTierBar(0, 12, TIMED_DUEL_SELECT->chosen_tier);
    if (chosen != 0) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawTimedDuelCursor(TIMED_DUEL_SELECT->chosen_duel);
    }
    DrawTimedDuelMedals(TIMED_DUEL_SELECT->chosen_tier, frame);
}
