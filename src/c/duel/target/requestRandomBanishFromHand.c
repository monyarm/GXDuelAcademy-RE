#include "global.h"
#include "structs/DuelField.h"

void SetTargetSelectRequest(u32, enum TargetRequest, u16, u16);

/* a second request before the first one is answered only raises its number of cards */
void RequestRandomBanishFromHand(u32 player, u32 count) {
    if (DUEL_FIELD->select.asking && DUEL_FIELD->select.request == REQUEST_RANDOM_BANISH)
        DUEL_FIELD->select.request_args[1] += count;
    else SetTargetSelectRequest(player, REQUEST_RANDOM_BANISH, 0, count);
}
