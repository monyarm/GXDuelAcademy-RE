#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void F_080EACBC(u16 y, u16 entry);
void F_080EA814(u16 x, u16 y, u16 entry);
void PulsePaletteColor(u32 palette, u32 color, u32 time);
void DrawPuzzleCursor(u16 puzzle);
void F_080EABD0(u16 entry, u16 picture, u16 x);

#define CHOSEN_ENTRY() \
    ((TimedDuelScreen.first_entry + TimedDuelScreen.chosen_entry) % TimedDuelScreen.entry_count)

/* draws the chosen entry of the list, with its cursor once `shown` */
void F_080EB064(u16 shown) {
    u16 x = 0;

    if (shown == 0) x = 60 - TimedDuelScreen.slide;
    F_080EACBC(20, CHOSEN_ENTRY());
    F_080EA814(0, 20, CHOSEN_ENTRY());
    if (shown) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawPuzzleCursor(TimedDuelScreen.chosen_puzzle);
    }
    F_080EABD0(CHOSEN_ENTRY(), TimedDuelScreen.puzzle_count, x);
}
