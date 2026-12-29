#include "global.h"
#include "game/duel.h"
#include "structs/PromptState.h"

void QueueShowCardCutIn(u32 player, u32 location) {
    enum Action action;
    if (!PromptState.open) {
        action = ACTION_SHOW_CARD_CUT_IN;
        if (player != 0) action = ACTION_PLAYER_1 | ACTION_SHOW_CARD_CUT_IN;
        QueueActionParams(action, (u16)location, 1);
    }
}
