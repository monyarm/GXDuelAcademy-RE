#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void F_080EAAF0(u16 time, s32 chosen);
void DrawPuzzleLevelCursor(u16 row);
void F_080EA854(u16 time, s32 except);
void PulsePaletteColor(u32 palette, u32 color, u16 time);

/* draws the puzzle list: sliding in (state 0), or in place with its scroll arrows and cursor */
void F_080EAFB0(u16 state) {
    u16 time = 0;

    if (state == 0) time = 60 - TimedDuelScreen.slide;
    F_080EAAF0(time, TimedDuelScreen.chosen_entry);
    if (state != 0) {
        if (TimedDuelScreen.first_entry != 0) {
            ObjAnimeDraw(&TimedDuelScreen.scroll_arrows[0], SCREEN_POSITION(112, 16), 0, 2);
            ObjAnimeUpdate(&TimedDuelScreen.scroll_arrows[0]);
        }
        if (TimedDuelScreen.first_entry < TimedDuelScreen.entry_count - 5) {
            ObjAnimeDraw(&TimedDuelScreen.scroll_arrows[1], SCREEN_POSITION(112, 144), 0, 2);
            ObjAnimeUpdate(&TimedDuelScreen.scroll_arrows[1]);
        }
        PulsePaletteColor(5, 15, SysState.vblank_count >> 2);
        DrawPuzzleLevelCursor(TimedDuelScreen.chosen_entry);
    }
    F_080EA854(time, TimedDuelScreen.chosen_entry);
}
