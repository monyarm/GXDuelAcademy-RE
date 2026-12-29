#include "global.h"
#include "audio_ids.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void SetTimedDuelRowOffset(u16 x);
void DrawTimedDuelTierBar(s32 x, s32 y, s32 tier);
void DrawTimedDuelTierTitle(s32 y, s32 tier);
void DrawTimedDuelTiers(u16 state);
void DrawTimedDuels(u16 state);
void PlaySfx(enum Sound sound);

/* the duels of a tier, 4 to a row: the cursor's keys, SELECT for the duel's rules, A to choose, B back */
void ChooseTimedDuel(void) {
    if (SysState.keys_pressed & KEY_UP) {
        if (TIMED_DUEL_SELECT->chosen_duel > 3u) {
            TIMED_DUEL_SELECT->chosen_duel -= 4;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_DOWN) {
        if (TIMED_DUEL_SELECT->chosen_duel <= 15u) {
            TIMED_DUEL_SELECT->chosen_duel += 4;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_LEFT) {
        if (TIMED_DUEL_SELECT->chosen_duel != 0) {
            TIMED_DUEL_SELECT->chosen_duel--;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        if (TIMED_DUEL_SELECT->chosen_duel <= 18u) {
            TIMED_DUEL_SELECT->chosen_duel++;
            PlaySfx(SOUND_CURSOR);
        }
    }
    if (SysState.keys_pressed & KEY_SELECT) {
        TIMED_DUEL_SELECT->rules_open = 1;
        TIMED_DUEL_SELECT->list_substep = 0;
    } else if (SysState.keys_pressed & KEY_A) {
        if (SaveData.timed_duels[TIMED_DUEL_SELECT->chosen_tier * 20 + TIMED_DUEL_SELECT->chosen_duel].open) {
            TIMED_DUEL_SELECT->duel_open = 1;
            TIMED_DUEL_SELECT->duel_step = 0;
            PlaySfx(SOUND_CONFIRM);
        } else PlaySfx(SOUND_ERROR);
    } else if (SysState.keys_pressed & KEY_B) {
        TIMED_DUEL_SELECT->list_step = 2;
        TIMED_DUEL_SELECT->slide = 60;
        SetTimedDuelRowOffset(0);
        PlaySfx(SOUND_CANCEL);
    }
    DrawTimedDuels(1);
}
