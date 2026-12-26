#include "global.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, u32, u16, u16);

/* the player Tributes a monster, but not the one at `except`, for the card at `source` */
void RequestTribute(u32 player, u8 except, u8 tribute_for, u32 source) {
    SetTargetSelectRequest(player, REQUEST_TRIBUTE, HALFWORD(except, tribute_for), source);
}
