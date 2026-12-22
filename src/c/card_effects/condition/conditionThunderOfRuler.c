#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionThunderOfRuler(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player != args->player) {
        switch (DUEL_FIELD->select.phase) {
            case PHASE_STANDBY:
                return 1;
        }
    }
    return 0;
}
