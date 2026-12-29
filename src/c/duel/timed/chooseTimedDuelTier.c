#include "global.h"
#include "audio_ids.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void SetTimedDuelRowOffset(u16 x);
void LoadChosenTitle(s32 level);
void DrawTimedDuelTiers(u16 state);
void PlaySfx(enum Sound sound);

/* the keys in the list of the five tiers: SELECT for the rules, A opens a tier, B leaves */
void ChooseTimedDuelTier(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (TIMED_DUEL_SELECT->chosen_tier != 0) {
            TIMED_DUEL_SELECT->chosen_tier--;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (TIMED_DUEL_SELECT->chosen_tier <= 3u) {
            TIMED_DUEL_SELECT->chosen_tier++;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_SELECT) {
        TIMED_DUEL_SELECT->rules_open = 1;
        TIMED_DUEL_SELECT->list_substep = 0;
    } else if (SysState.keys_pressed & KEY_A) {
        TIMED_DUEL_SELECT->list_step = 3;
        TIMED_DUEL_SELECT->slide = 60;
        SetTimedDuelRowOffset(0);
        LoadChosenTitle(TIMED_DUEL_SELECT->chosen_tier);
        PlaySfx(SOUND_CONFIRM);
    } else if (SysState.keys_pressed & KEY_B) {
        TIMED_DUEL_SELECT->list_step = 5;
        TIMED_DUEL_SELECT->slide = 60;
        TIMED_DUEL_SELECT->chosen_tier = 5;
        SetTimedDuelRowOffset(0);
        PlaySfx(SOUND_CANCEL);
    }
    DrawTimedDuelTiers(1);
}
