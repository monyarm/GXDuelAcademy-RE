#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevelTitle(u16 y, u16 entry);
void DrawPuzzleLevelBar(u16 x, u16 y, u16 entry);
void PulsePaletteColor(u32 palette, u32 color, u32 time);
void DrawPuzzleCursor(u16 puzzle);
void DrawPuzzlePlates(u16 entry, u16 picture, u16 x);

/* draws the chosen entry of the list, with its cursor once `shown` */
void DrawPuzzles(u16 shown) {
    u16 x = 0;

    if (shown == 0) x = 60 - TimedDuelScreen.slide;
    DrawPuzzleLevelTitle(20, PUZZLE_LEVEL);
    DrawPuzzleLevelBar(0, 20, PUZZLE_LEVEL);
    if (shown) {
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawPuzzleCursor(TimedDuelScreen.chosen_puzzle);
    }
    DrawPuzzlePlates(PUZZLE_LEVEL, TimedDuelScreen.puzzle_count, x);
}
