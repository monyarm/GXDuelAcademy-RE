#include "global.h"
#include "structs/TimedDuelScreen.h"

void TimedDuelPackChoiceSm(void);
void TimedDuelRulesPopupSm(void);
s32 F_080C87A0(void);
s32 F_080C8804(void);
void F_080C8C7C(void);
void F_080C8D98(void);
void F_080C8ED8(void);
void F_080C9034(void);
void F_080C9A50(u32);

s32 TimedDuelSelectionSm(void) {
    if (TIMED_DUEL_SELECT->pack_choice_open) TimedDuelPackChoiceSm();
    else if (TIMED_DUEL_SELECT->rules_open) TimedDuelRulesPopupSm();
    else switch (TIMED_DUEL_SELECT->list_step) {
            case 0:
                if (F_080C87A0()) {
                    TIMED_DUEL_SELECT->chosen_tier = 0;
                    TIMED_DUEL_SELECT->list_step = 1;
                    F_080C9A50(1);
                } else F_080C9A50(0);
                break;
            case 1:
                F_080C8C7C();
                break;
            case 2:
                F_080C8D98();
                break;
            case 3:
                F_080C8ED8();
                break;
            case 4:
                F_080C9034();
                break;
            case 5:
                if (F_080C8804()) return 1;
                F_080C9A50(0);
                break;
        }
    return 0;
}
