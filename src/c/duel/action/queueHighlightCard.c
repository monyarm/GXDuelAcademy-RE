#include "global.h"
#include "game/duel.h"
#include "structs/PromptState.h"

void QueueHighlightCard(u32 player, u32 location) {
    s32 action;
    if (!(*(u8 *)&PromptState & 1)) {
        action = ACTION_HIGHLIGHT_CARD;
        if (player != 0) action = ACTION_PLAYER_1 | ACTION_HIGHLIGHT_CARD;
        QueueActionParams(action, (u16)location, 1);
    }
}
