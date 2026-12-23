#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelField.h"

void RefreshCardStats(u32 location);
void RefreshMonsterAttackFlags(void);

void RefreshAllCardStats(void) {
    s32 player, i;

    for (player = 0; player < 2; player++) {
        for (i = 0; i < 11; i++) RefreshCardStats(DUEL_FIELD->select.field[player][i]);
        for (i = 0; i < Duelist[player].hand_count; i++) RefreshCardStats(Duelist[player].hand[i]);
    }
    RefreshMonsterAttackFlags();
    ActionQueue.running = 0;
}
