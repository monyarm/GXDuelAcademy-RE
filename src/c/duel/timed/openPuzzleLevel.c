#include "global.h"
#include "structs/TimedDuelScreen.h"
void StartLineScroll(u16 x);
void DrawPuzzleLevelBar(s32 x, s32 y, s32 level);
void DrawPuzzleLevelTitle(s32 y, s32 level);
void ShowPuzzleTitle(u16 number, u16 puzzle);
void LoadPuzzlePlates(s32 level, s32 count);
void DrawPuzzleLevels(u16 state);
void DrawPuzzles(u16 state);
u16 GetPuzzleId(u16 level, u16 number);
u16 CountPuzzlesInLevel(u16 level);
s32 SlideInPuzzles(void);
s32 SlideOutPuzzleLevels(void);
void FastClearMemory(void *dst, s32 size);

/* from the levels to the puzzles of the one chosen: the levels slide out, the level's bar moves to the top, the
   puzzles slide in and the text below comes up */
void OpenPuzzleLevel(void) {
    s32 y = (TimedDuelScreen.chosen_entry * 3 + 3) * 8;
    u16 distance;

    switch (TimedDuelScreen.puzzle_substep) {
        case 0:
            if (SlideOutPuzzleLevels()) {
                TimedDuelScreen.slide = 0;
                TimedDuelScreen.puzzle_substep++;
                FastClearMemory(BG_MAP(1), 0x1000);
                DrawPuzzleLevelTitle(y, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, y, PUZZLE_LEVEL);
            } else {
                if (TimedDuelScreen.slide <= 1) DrawPuzzleLevelTitle(y, PUZZLE_LEVEL);
                DrawPuzzleLevels(0);
            }
            break;
        case 1:
            distance = y - 20;

            if (++TimedDuelScreen.slide > distance / 8) {
                StartLineScroll(272);
                TimedDuelScreen.puzzle_count = CountPuzzlesInLevel(PUZZLE_LEVEL);
                TimedDuelScreen.chosen_puzzle = 0;
                LoadPuzzlePlates(PUZZLE_LEVEL, TimedDuelScreen.puzzle_count);
                TimedDuelScreen.slide = 0;
                TimedDuelScreen.puzzle_substep++;
                DrawPuzzleLevelTitle(y - distance, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, y - distance, PUZZLE_LEVEL);
            } else {
                DrawPuzzleLevelTitle(y - TimedDuelScreen.slide * 8, PUZZLE_LEVEL);
                DrawPuzzleLevelBar(0, y - TimedDuelScreen.slide * 8, PUZZLE_LEVEL);
            }
            break;
        case 2:
            if (SlideInPuzzles()) {
                TimedDuelScreen.puzzle_substep++;
                DrawPuzzles(1);
            } else DrawPuzzles(0);
            break;
        case 3:
            distance = TimedDuelScreen.slide * 8;

            if (distance < 40) {
                TimedDuelScreen.slide++;
                REG_BG2VOFS = distance + 216;
            } else {
                REG_BG2VOFS = 0;
                ShowPuzzleTitle(TimedDuelScreen.chosen_puzzle + 1,
                                GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle));
                REG_DISPCNT |= DISPCNT_BG3;
                TimedDuelScreen.slide = 0;
                TimedDuelScreen.puzzle_substep = 0;
                TimedDuelScreen.puzzle_step = 4;
            }
            DrawPuzzles(1);
            break;
    }
}
