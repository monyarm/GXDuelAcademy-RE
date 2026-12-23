#include "global.h"
#include "game/action.h"

/* is a move of this card already collected? */
u16 IsCardMoveQueued(u32 location) {
    s32 i;
    for (i = 0; i < ActionQueue.move_count; i++) {
        if (ActionQueue.moved_cards[i] == location) return 1;
    }
    return 0;
}
