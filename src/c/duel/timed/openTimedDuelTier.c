#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void SetTimedDuelRowOffset(u16 x);
void DrawTimedDuelTierBar(s32 x, s32 y, s32 tier);
void DrawTimedDuelTierTitle(s32 y, s32 tier);
void DrawTimedDuelTiers(u16 state);
void DrawTimedDuels(u16 state);
s32 SlideOutTimedDuelTiers(void);
s32 SlideInTimedDuels(void);
void LoadTimedDuelPlates(s32 tier);
void FastClearMemory(void *dst, s32 size);

/* from the tiers to the duels of one: the tiers slide out, the tier's bar moves up and the duels slide in */
void OpenTimedDuelTier(void) {
    s32 y = (TIMED_DUEL_SELECT->chosen_tier * 3 + 3) * 8;

    switch (TIMED_DUEL_SELECT->list_substep) {
        case 0:
            if (SlideOutTimedDuelTiers()) {
                TIMED_DUEL_SELECT->slide = 0;
                TIMED_DUEL_SELECT->list_substep++;
                FastClearMemory(BG_MAP(1), 0x1000);
                DrawTimedDuelTierTitle(y, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, y, TIMED_DUEL_SELECT->chosen_tier);
            } else {
                if (TIMED_DUEL_SELECT->slide <= 1) DrawTimedDuelTierTitle(y, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTiers(0);
            }
            break;
        case 1: {
            u16 distance = y - 12;

            if (++TIMED_DUEL_SELECT->slide > distance >> 3) {
                SetTimedDuelRowOffset(272);
                LoadTimedDuelPlates(TIMED_DUEL_SELECT->chosen_tier);
                TIMED_DUEL_SELECT->slide = 0;
                TIMED_DUEL_SELECT->list_substep++;
                DrawTimedDuelTierTitle(y - distance, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, y - distance, TIMED_DUEL_SELECT->chosen_tier);
            } else {
                DrawTimedDuelTierTitle(y - TIMED_DUEL_SELECT->slide * 8, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, y - TIMED_DUEL_SELECT->slide * 8, TIMED_DUEL_SELECT->chosen_tier);
            }
            break;
        }
        case 2:
            if (SlideInTimedDuels()) {
                TIMED_DUEL_SELECT->slide = 0;
                TIMED_DUEL_SELECT->list_substep = 0;
                TIMED_DUEL_SELECT->list_step = 4;
                DrawTimedDuels(1);
            } else DrawTimedDuels(0);
            break;
    }
}
