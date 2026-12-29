#include "global.h"
#include "audio_ids.h"
#include "game/calendar.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void StartDuel(enum DuelKind kind, u32 duel);
void PlayMusic(enum Music music);
u16 FadeOutTimedDuelList(void);
u16 FadeInTimedDuelList(void);
void OpenTimedDuelsInReach(void);
void CountTimedDuelsWon(void);
void LoadTimedDuelSelect(void);
void LoadTimedDuelPlates(u32 tier);
void LoadChosenTitle(u32 tier);

void RunTimedDuel(void) {
    switch (TIMED_DUEL_SELECT->duel_step) {
        case 0:
            if (FadeOutTimedDuelList()) {
                StartDuel(DUEL_KIND_POOL,
                          TIMED_DUEL_SELECT->chosen_tier * 20 + TIMED_DUEL_SELECT->chosen_duel);
                TIMED_DUEL_SELECT->duel_step++;
            }
            break;
        case 1:
            if (SysState.run_duel()) {
                enum Weekday day = WEEKDAY(SaveData.today);
                if (day == SATURDAY || day == SUNDAY) PlayMusic(MUSIC_WEEKEND);
                else PlayMusic(MUSIC_WEEKDAY);
                OpenTimedDuelsInReach();
                CountTimedDuelsWon();
                LoadTimedDuelSelect();
                LoadTimedDuelPlates(TIMED_DUEL_SELECT->chosen_tier);
                LoadChosenTitle(TIMED_DUEL_SELECT->chosen_tier);
                TIMED_DUEL_SELECT->duel_step++;
            }
            break;
        case 2:
            if (FadeInTimedDuelList()) {
                TIMED_DUEL_SELECT->duel_open = 0;
                TIMED_DUEL_SELECT->duel_step = 0;
                TIMED_DUEL_SELECT->list_step = 4;
            }
            break;
    }
}
