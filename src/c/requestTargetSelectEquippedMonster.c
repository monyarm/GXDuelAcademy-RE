#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

void RequestTargetSelectEquippedMonster(u32 player, u32 a) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = 20;
    DUEL_FIELD->select.request_args[0] = a;
    FlushTargetSelectRequest();
}
