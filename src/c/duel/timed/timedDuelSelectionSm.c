#include "global.h"
#include "structs/TimedDuelScreen.h"

void TimedDuelPackChoiceSm(void);
void TimedDuelRulesPopupSm(void);
s32 SlideInTimedDuelTiers(void);
s32 SlideOutTimedDuelTiers(void);
void ChooseTimedDuelTier(void);
void CloseTimedDuelTier(void);
void OpenTimedDuelTier(void);
void ChooseTimedDuel(void);
void DrawTimedDuelTiers(u32);

s32 TimedDuelSelectionSm(void) {
    if (TIMED_DUEL_SELECT->pack_choice_open) TimedDuelPackChoiceSm();
    else if (TIMED_DUEL_SELECT->rules_open) TimedDuelRulesPopupSm();
    else switch (TIMED_DUEL_SELECT->list_step) {
            case 0:
                if (SlideInTimedDuelTiers()) {
                    TIMED_DUEL_SELECT->chosen_tier = 0;
                    TIMED_DUEL_SELECT->list_step = 1;
                    DrawTimedDuelTiers(1);
                } else DrawTimedDuelTiers(0);
                break;
            case 1:
                ChooseTimedDuelTier();
                break;
            case 2:
                CloseTimedDuelTier();
                break;
            case 3:
                OpenTimedDuelTier();
                break;
            case 4:
                ChooseTimedDuel();
                break;
            case 5:
                if (SlideOutTimedDuelTiers()) return 1;
                DrawTimedDuelTiers(0);
                break;
        }
    return 0;
}
