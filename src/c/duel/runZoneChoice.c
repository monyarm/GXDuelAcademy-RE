#include "global.h"
#include "structs/DuelState.h"

u16 AskForChoice(u16);
s32 ChooseZoneKeys(u16 choices);
u16 CloseZoneChoice(u16);

/* a choice among places from start to end; 2 once one is chosen */
s32 RunZoneChoice(void) {
    s32 result;

    switch (DuelState.zone_choice_step) {
        case 1:
            if (AskForChoice(DuelState.zone_choices)) DuelState.zone_choice_step++;
            return 0;
        case 2:
            result = ChooseZoneKeys(DuelState.zone_choices);
            if (result == -1) DuelState.zone_choice_step++;
            else if (result == 1) DuelState.zone_choice_step = 4;
            break;
        case 3:
            if (CloseZoneChoice(DuelState.zone_choices)) DuelState.zone_choice_step = 0;
            break;
        case 4:
            if (CloseZoneChoice(DuelState.zone_choices)) {
                DuelState.zone_choice_step = 0;
                return 2;
            }
            break;
    }
    return 0;
}
