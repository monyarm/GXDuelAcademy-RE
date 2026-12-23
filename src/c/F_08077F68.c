#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void F_0806C578(u32 player, u32 location);

void F_08077F68(void) {
    QueueActionParams(ACTION_SET_CARD_FLAG, DuelState.unk_1C_9, CARD_FLAG_SUMMONED_THIS_TURN);
    F_0806C578(0, DuelState.unk_1C_9);
    DUEL_FIELD->select.unk_59_0 = 0;
}
