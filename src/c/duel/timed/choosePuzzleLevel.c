#include "global.h"
#include "audio_ids.h"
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

void DrawPuzzleLevelMaps(void);
void LoadChosenTitle(s32 level);
void PlaySfx(enum Sound sound);

/* the keys in the list of puzzle levels: 5 rows are shown, A opens a level, B leaves */
void ChoosePuzzleLevel(void) {
    s32 scrolled = 0;

    if (SysState.keys_pressed & KEY_UP) {
        if (TimedDuelScreen.chosen_entry == 0) {
            if (TimedDuelScreen.first_entry != 0) {
                TimedDuelScreen.first_entry--;
                scrolled = 1;
                PlaySfx(SOUND_CURSOR);
            }
        } else {
            TimedDuelScreen.chosen_entry--;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (TimedDuelScreen.chosen_entry > 3u) {
            if (TimedDuelScreen.first_entry < TimedDuelScreen.entry_count - 5) {
                TimedDuelScreen.first_entry++;
                scrolled = 1;
                PlaySfx(SOUND_CURSOR);
            }
        } else {
            TimedDuelScreen.chosen_entry++;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (scrolled) DrawPuzzleLevelMaps();
    if (SysState.keys_pressed & KEY_A) {
        TimedDuelScreen.puzzle_step = 3;
        TimedDuelScreen.slide = 60;
        StartLineScroll(0);
        LoadChosenTitle(PUZZLE_LEVEL);
        PlaySfx(SOUND_CONFIRM);
    } else if (SysState.keys_pressed & KEY_B) {
        TimedDuelScreen.puzzle_step = 5;
        TimedDuelScreen.slide = 60;
        TimedDuelScreen.chosen_entry = 5;
        StartLineScroll(0);
        PlaySfx(SOUND_CANCEL);
    }
    DrawPuzzleLevels(1);
}
