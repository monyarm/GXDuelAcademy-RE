#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void DrawPuzzleCounts(u16 time, s32 chosen);
void DrawPuzzleLevelCursor(u16 row);
void DrawPuzzleLevelBars(u16 time, s32 except);
void PulsePaletteColor(u32 palette, u32 color, u16 time);

/* draws the puzzle list: sliding in (state 0), or in place with its scroll arrows and cursor */
void DrawPuzzleLevels(u16 state) {
    u16 time = 0;

    if (state == 0) time = 60 - TimedDuelScreen.slide;
    DrawPuzzleCounts(time, TimedDuelScreen.chosen_entry);
    if (state != 0) {
        if (TimedDuelScreen.first_entry != 0) {
            ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_ARROW_UP], SCREEN_POSITION(112, 16), 0, 2);
            ObjAnimeUpdate(&TimedDuelScreen.objects[PUZZLE_ARROW_UP]);
        }
        if (TimedDuelScreen.first_entry < TimedDuelScreen.entry_count - 5) {
            ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_ARROW_DOWN], SCREEN_POSITION(112, 144), 0, 2);
            ObjAnimeUpdate(&TimedDuelScreen.objects[PUZZLE_ARROW_DOWN]);
        }
        PulsePaletteColor(5, 15, SysState.vblank_count / 4);
        DrawPuzzleLevelCursor(TimedDuelScreen.chosen_entry);
    }
    DrawPuzzleLevelBars(time, TimedDuelScreen.chosen_entry);
}
