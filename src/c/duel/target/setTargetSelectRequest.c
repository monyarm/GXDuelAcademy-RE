#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

/* asks a player for something */
void SetTargetSelectRequest(u32 player, u32 request, u16 arg, u16 arg2) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = (u16)request;
    DUEL_FIELD->select.request_args[0] = arg;
    DUEL_FIELD->select.request_args[1] = arg2;
    FlushTargetSelectRequest();
}
