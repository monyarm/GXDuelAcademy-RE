#include "global.h"
#include "structs/DuelField.h"

void RequestDiscardWithoutCause(u32, u32, u32);

s32 DiscardToSummon(u32 a, u32 b) {
    u8 unused[256];

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            RequestDiscardWithoutCause(0, 1, b);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        default:
            return 1;
    }
}
