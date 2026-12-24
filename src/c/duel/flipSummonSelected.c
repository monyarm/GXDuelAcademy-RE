#include "global.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

void RecordFlipSummon(u32 player, u32 location);

void FlipSummonSelected(void) {
    QueueActionParams(ACTION_SET_CARD_FLAG, DuelState.command_location, CARD_FLAG_POSITION_FIXED);
    RecordFlipSummon(0, DuelState.command_location);
    DUEL_FIELD->select.command_running = 0;
}
