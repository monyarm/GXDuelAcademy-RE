#include "global.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, enum TargetRequest, u16, u16);

/* the player discards cards, but not the one at the location */
void RequestDiscardExcept(u32 player, u32 count, u16 unused, u16 by_opponent, u32 except) {
    u16 cause = unused != 0;

    if (by_opponent != 0) cause |= 2;
    SetTargetSelectRequest(player, REQUEST_DISCARD_EXCEPT, HALFWORD(LOW_BYTE(count), (u8)except), cause);
}
