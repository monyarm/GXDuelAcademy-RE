#include "global.h"
#include "structs/DuelField.h"

void FlushTargetSelectRequest(void);

void RequestSpellCounters(u32 player, u32 count) {
    DUEL_FIELD->select.request_player = player;
    DUEL_FIELD->select.request = REQUEST_SPELL_COUNTERS;
    DUEL_FIELD->select.request_args[0] = count;
    FlushTargetSelectRequest();
}
