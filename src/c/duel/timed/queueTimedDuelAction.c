#include "global.h"
#include "game/duel.h"
#include "structs/DeckPool.h"

s32 GetTimedDuelActionCount(u32 duel);
void QueueActionParams3(enum Action action, u16 a, u16 b, u16 c);

void QueueTimedDuelAction(s32 duel, s32 i) {
    const struct DeckAction *actions = deck_pool_table[duel].deck->start_actions;

    if (actions != NULL && i < GetTimedDuelActionCount(duel))
        QueueActionParams3(actions[i].action, actions[i].params[0], actions[i].params[1],
                           actions[i].params[2]);
}
