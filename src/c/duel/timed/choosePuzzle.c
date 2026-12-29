#include "global.h"
#include "audio_ids.h"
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
void UpdatePuzzleUnlocks(void);
u16 CountPuzzleLevels(void);
void ClearPuzzleTitle(void);
void CountPuzzlesSolved(void);
void PlaySfx(enum Sound sound);

/* the keys among the puzzles of a level, 4 to a row: A starts the duel or question, B goes back.  A puzzle
   without one (topic 0xFFFF) counts as solved at once */
void ChoosePuzzle(void) {
    s32 moved = 0;

    if (SysState.keys_pressed & KEY_UP) {
        if (TimedDuelScreen.chosen_puzzle > 3u) {
            TimedDuelScreen.chosen_puzzle -= 4;
            moved = 1;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (TimedDuelScreen.chosen_puzzle < TimedDuelScreen.puzzle_count - 4) {
            TimedDuelScreen.chosen_puzzle += 4;
            moved = 1;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (TimedDuelScreen.chosen_puzzle != 0) {
            TimedDuelScreen.chosen_puzzle--;
            moved = 1;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (TimedDuelScreen.chosen_puzzle < TimedDuelScreen.puzzle_count - 1) {
            TimedDuelScreen.chosen_puzzle++;
            moved = 1;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (moved)
        ShowPuzzleTitle(TimedDuelScreen.chosen_puzzle + 1,
                        GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle));
    if (SysState.keys_pressed & KEY_A) {
        if (lesson_topic_values[GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle)] == 0xFFFF) {
            SaveData.puzzles[GetPuzzleId(PUZZLE_LEVEL, TimedDuelScreen.chosen_puzzle)].won = 1;
            UpdatePuzzleUnlocks();
            TimedDuelScreen.entry_count = CountPuzzleLevels();
            CountPuzzlesSolved();
            PlaySfx(SOUND_ERROR);
        } else {
            TimedDuelScreen.puzzle_open = 1;
            TimedDuelScreen.open_step = 0;
            PlaySfx(SOUND_CONFIRM);
        }
    } else if (SysState.keys_pressed & KEY_B) {
        TimedDuelScreen.puzzle_step = 2;
        TimedDuelScreen.slide = 0;
        ClearPuzzleTitle();
        PlaySfx(SOUND_CANCEL);
    }
    if (TimedDuelScreen.scroll_background) {
        TimedDuelScreen.background_x++;
        REG_BG3HOFS = TimedDuelScreen.background_x;
    }
    DrawPuzzles(1);
}
