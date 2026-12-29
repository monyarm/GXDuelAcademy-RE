#include "global.h"
#include "game/duel.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, enum TargetRequest, u16, u16);

/* the player discards `count` cards, and none is ruled out */
void RequestDiscard(u32 player, u32 count, u16 unused, u16 by_opponent) {
    u16 cause = unused != 0;

    if (by_opponent != 0) cause |= 2;
    SetTargetSelectRequest(player, REQUEST_DISCARD, HALFWORD(count, LOCATION_NONE), cause);
}
