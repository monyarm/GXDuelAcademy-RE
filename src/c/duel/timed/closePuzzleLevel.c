#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void StartLineScroll(u16 x);
void DrawPuzzleLevelBar(s32 x, s32 y, s32 level);
void DrawPuzzleLevelTitle(s32 y, s32 level);
void ShowPuzzleTitle(u16 number, u16 puzzle);
void LoadPuzzlePlates(s32 level, s32 count);
void DrawPuzzleLevels(u16 state);
void DrawPuzzles(u16 state);
u16 GetPuzzleId(u16 level, u16 number);

s32 SlideInPuzzleLevels(void);
s32 SlideOutPuzzles(void);
void DrawPuzzleLevelMaps(void);
void FastClearMemory(void *dst, s32 size);

/* from the puzzles of a level back to the levels: the text below goes down, the puzzles slide out, the level's
   bar moves to its place in the list and the levels slide in */
void ClosePuzzleLevel(void) {
    s32 y = (TimedDuelScreen.chosen_entry * 3 + 3) * 8;

    switch (TimedDuelScreen.puzzle_substep) {
        case 0: {
            u16 down = TimedDuelScreen.slide * 8;

            if (down < 40) {
                TimedDuelScreen.slide++;
                REG_BG2VOFS = 256 - down;
            } else {
                REG_BG2VOFS = 216;
                StartLineScroll(0);
                TimedDuelScreen.slide = 60;
                TimedDuelScreen.puzzle_substep++;
            }
            DrawPuzzles(1);
            break;
        }
        case 1:
            if (SlideOutPuzzles()) {
                FastClearMemory((u8 *)&VRAM + 0x800, 0x1000);
                TimedDuelScreen.slide = 0;
                TimedDuelScreen.puzzle_substep++;
                DrawPuzzleLevelTitle(20, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, 20, PUZZLE_LEVEL);
            } else DrawPuzzles(0);
            break;
        case 2: {
            u16 distance = y - 20;

            if (++TimedDuelScreen.slide > distance >> 3) {
                StartLineScroll(272);
                DrawPuzzleLevelMaps();
                TimedDuelScreen.slide = 0;
                TimedDuelScreen.puzzle_substep++;
                DrawPuzzleLevelTitle(y, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, y, PUZZLE_LEVEL);
                SlideInPuzzleLevels();
            } else {
                DrawPuzzleLevelTitle(TimedDuelScreen.slide * 8 + 20, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, TimedDuelScreen.slide * 8 + 20, PUZZLE_LEVEL);
            }
            break;
        }
        case 3:
            if (SlideInPuzzleLevels()) {
                TimedDuelScreen.puzzle_step = 1;
                TimedDuelScreen.puzzle_substep = 0;
                DrawPuzzleLevels(1);
            } else DrawPuzzleLevels(0);
            break;
    }
}
