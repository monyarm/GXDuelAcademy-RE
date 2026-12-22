#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionOverpoweringEye(void) {
    switch (DUEL_FIELD->select.unk_1E_2) {
        case 2:
            return 1;
    }
    return 0;
}
