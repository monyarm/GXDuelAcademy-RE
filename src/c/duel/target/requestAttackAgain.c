#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

void RequestAttackAgain(u32 player, u32 location, u32 other_question) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = REQUEST_ATTACK_AGAIN;
    DUEL_FIELD->select.request_args[0] = (u8)location | (u8)other_question << 8;
    FlushTargetSelectRequest();
}
