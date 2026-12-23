#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void F_080C99FC(u32 x, u32 duelist);
void F_080C95B4(u32 a, u32 b, u32 duelist);
void F_080C9668(u32 a);
void F_080C96AC(u32 duelist, u32 frame);
void PulsePaletteColor(u16 palette, u16 color, u16 time);

void F_080C9AB4(u16 chosen) {
    u16 frame = 0;

    if (chosen == 0) frame = 60 - TimedDuelScreen.unk_E;
    F_080C99FC(12, TimedDuelScreen.unk_A_0);
    F_080C95B4(0, 12, TimedDuelScreen.unk_A_0);
    if (chosen != 0) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        F_080C9668(TimedDuelScreen.unk_A_4);
    }
    F_080C96AC(TimedDuelScreen.unk_A_0, frame);
}
