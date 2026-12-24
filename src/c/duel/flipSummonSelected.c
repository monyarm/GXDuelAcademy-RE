#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void RecordFlipSummon(u32 player, u32 location);

void FlipSummonSelected(void) {
    QueueActionParams(ACTION_SET_CARD_FLAG, DuelState.unk_1C_9, CARD_FLAG_SUMMONED_THIS_TURN);
    RecordFlipSummon(0, DuelState.unk_1C_9);
    DUEL_FIELD->select.unk_59_0 = 0;
}
