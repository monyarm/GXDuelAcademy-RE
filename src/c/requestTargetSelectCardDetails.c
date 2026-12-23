#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

void RequestTargetSelectCardDetails(u32 player, u32 a, u32 b) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = 19;
    DUEL_FIELD->select.request_arg = (u8)a | (u8)b << 8;
    FlushTargetSelectRequest();
}
