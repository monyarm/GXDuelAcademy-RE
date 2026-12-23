#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void F_080C99FC(u32 x, u32 duelist);
void F_080C95B4(u32 a, u32 b, u32 duelist);
void DrawTimedDuelCursor(u32 a);
void DrawTimedDuelMedals(u32 duelist, u32 frame);
void PulsePaletteColor(u16 palette, u16 color, u16 time);

void F_080C9AB4(u16 chosen) {
    u16 frame = 0;

    if (chosen == 0) frame = 60 - TIMED_DUEL_SELECT->slide;
    F_080C99FC(12, TIMED_DUEL_SELECT->chosen_tier);
    F_080C95B4(0, 12, TIMED_DUEL_SELECT->chosen_tier);
    if (chosen != 0) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawTimedDuelCursor(TIMED_DUEL_SELECT->chosen_duel);
    }
    DrawTimedDuelMedals(TIMED_DUEL_SELECT->chosen_tier, frame);
}
