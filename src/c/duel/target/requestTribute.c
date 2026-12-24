#include "global.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, u32, u16, u16);

/* the player tributes a monster in one of the states, but not the one at the location `except` */
void RequestTribute(u32 player, u8 except, u8 states, u32 source) {
    SetTargetSelectRequest(player, REQUEST_TRIBUTE, except | (states << 8), source);
}
