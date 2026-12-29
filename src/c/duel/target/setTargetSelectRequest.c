#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

/* asks a player for something */
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u16 request_arg0, u16 request_arg1) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = (u16)request;
    DUEL_FIELD->select.request_args[0] = request_arg0;
    DUEL_FIELD->select.request_args[1] = request_arg1;
    FlushTargetSelectRequest();
}
