#include "global.h"
#include "game/duel.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, enum TargetRequest, u16, u16);

/* the player Tributes a monster, but not the one at `except`, for the card at `source` */
void RequestTribute(u32 player, u8 except, enum TributeFor tribute_for, u32 source) {
    SetTargetSelectRequest(player, REQUEST_TRIBUTE, HALFWORD(except, tribute_for), source);
}
