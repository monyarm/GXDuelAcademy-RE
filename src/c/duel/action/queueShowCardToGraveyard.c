#include "global.h"
#include "game/duel.h"
#include "structs/PromptState.h"

void QueueShowCardToGraveyard(u32 player, u32 location) {
    enum Action action;
    if (!PromptState.open) {
        action = ACTION_SHOW_CARD_TO_GRAVEYARD;
        if (player != 0) action = ACTION_PLAYER_1 | ACTION_SHOW_CARD_TO_GRAVEYARD;
        QueueActionParams(action, (u16)location, 1);
    }
}
