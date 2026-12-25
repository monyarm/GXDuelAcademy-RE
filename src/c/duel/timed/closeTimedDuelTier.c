#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"
void SetTimedDuelRowOffset(u16 x);
void DrawTimedDuelTierBar(s32 x, s32 y, s32 tier);
void DrawTimedDuelTierTitle(s32 y, s32 tier);
void DrawTimedDuelTiers(u16 state);
void DrawTimedDuels(u16 state);
s32 SlideInTimedDuelTiers(void);
s32 SlideOutTimedDuels(void);
void DrawTimedDuelTierMaps(void);
void FastClearMemory(void *dst, s32 size);

/* from the duels of a tier back to the tiers: the duels slide out, the tier's bar moves down to its place in
   the list and the tiers slide in */
void CloseTimedDuelTier(void) {
    s32 y = (TIMED_DUEL_SELECT->chosen_tier * 3 + 3) * 8;

    switch (TIMED_DUEL_SELECT->list_substep) {
        case 0:
            if (SlideOutTimedDuels()) {
                FastClearMemory(BG_MAP(1), 0x1000);
                TIMED_DUEL_SELECT->slide = 0;
                TIMED_DUEL_SELECT->list_substep++;
                DrawTimedDuelTierTitle(12, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, 12, TIMED_DUEL_SELECT->chosen_tier);
            } else DrawTimedDuels(0);
            break;
        case 1: {
            u16 distance = y - 12;

            if (++TIMED_DUEL_SELECT->slide > distance >> 3) {
                SetTimedDuelRowOffset(272);
                DrawTimedDuelTierMaps();
                TIMED_DUEL_SELECT->slide = 0;
                TIMED_DUEL_SELECT->list_substep++;
                DrawTimedDuelTierTitle(y, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, y, TIMED_DUEL_SELECT->chosen_tier);
                SlideInTimedDuelTiers();
            } else {
                DrawTimedDuelTierTitle(TIMED_DUEL_SELECT->slide * 8 + 12, TIMED_DUEL_SELECT->chosen_tier);
                DrawTimedDuelTierBar(0, TIMED_DUEL_SELECT->slide * 8 + 12, TIMED_DUEL_SELECT->chosen_tier);
            }
            break;
        }
        case 2:
            if (SlideInTimedDuelTiers()) {
                TIMED_DUEL_SELECT->list_step = 1;
                TIMED_DUEL_SELECT->list_substep = 0;
                DrawTimedDuelTiers(1);
            } else DrawTimedDuelTiers(0);
            break;
    }
}
