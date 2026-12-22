#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionOverpoweringEye(void) {
    switch (DUEL_FIELD->select.phase) {
        case PHASE_MAIN_1:
            return 1;
    }
    return 0;
}
