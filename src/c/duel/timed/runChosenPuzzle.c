#include "global.h"
#include "structs/SaveData.h"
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

extern const u16 lesson_topic_values[];
u16 FadeOutPuzzleScreen(void);
u16 FadeInPuzzleScreen(void);
void OpenTutorialDeckList(u32 question);
u16 RunDeckEditStepsByIndex(void);
void StartDuel(enum DuelKind kind, u32 duel);
void UpdatePuzzleUnlocks(void);
u16 CountPuzzleLevels(void);
void LoadPuzzleScreenGraphics(void);
void LoadChosenTitle(s32 level);
void CountPuzzlesSolved(void);

/* the chosen puzzle's duel, or question in the second level: fades out, runs it, then loads the list again */
void RunChosenPuzzle(void) {
    switch (TimedDuelScreen.open_step) {
        case 0:
            if (FadeOutPuzzleScreen()) {
                u16 topic = lesson_topic_values[GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle)];

                if (PUZZLE_LEVEL == 1) {
                    OpenTutorialDeckList(topic);
                    TimedDuelScreen.run = RunDeckEditStepsByIndex;
                } else {
                    StartDuel(4, topic);
                    TimedDuelScreen.run = SysState.run_duel;
                }
                TimedDuelScreen.open_step++;
            }
            break;
        case 1:
            if (TimedDuelScreen.run()) {
                SaveData.puzzles[GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle)].won = 1;
                UpdatePuzzleUnlocks();
                TimedDuelScreen.entry_count = CountPuzzleLevels();
                CountPuzzlesSolved();
                LoadPuzzleScreenGraphics();
                LoadChosenTitle(PUZZLE_LEVEL);
                LoadPuzzlePlates(PUZZLE_LEVEL, TimedDuelScreen.puzzle_count);
                REG_BG2VOFS = 0;
                ShowPuzzleTitle(TimedDuelScreen.chosen_puzzle + 1,
                                GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle));
                REG_DISPCNT |= DISPCNT_BG3;
                TimedDuelScreen.open_step++;
            }
            break;
        case 2:
            if (FadeInPuzzleScreen()) {
                TimedDuelScreen.puzzle_open = 0;
                TimedDuelScreen.open_step = 0;
            }
            break;
    }
}
