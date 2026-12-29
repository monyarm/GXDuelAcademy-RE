#include "global.h"
#include "structs/TargetSelect.h"

void SetTargetSelectRequest(u32, enum TargetRequest, u16, u16);

void RequestDiscardWithoutCause(u32 player, u8 count, u8 except) {
    SetTargetSelectRequest(player, REQUEST_DISCARD_EXCEPT, HALFWORD(count, except), 0);
}
