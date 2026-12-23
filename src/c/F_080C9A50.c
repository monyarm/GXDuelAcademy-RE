#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void F_080C99AC(u32, u32);
void PulsePaletteColor(u32, u32, u32);
void F_080C9638(u32);
void F_080C95EC(u32, u32);

void F_080C9A50(u16 open) {
    u16 left = 0;

    if (open == 0) left = 60 - TimedDuelScreen.unk_E;
    F_080C99AC(left, TimedDuelScreen.unk_A_0);
    if (open) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        F_080C9638(TimedDuelScreen.unk_A_0);
    }
    F_080C95EC(left, TimedDuelScreen.unk_A_0);
}
