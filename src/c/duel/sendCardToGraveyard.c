#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

u16 IsCardMoveQueued(u32 location);

/* collect a card move for ProcessCardActions, one per card; `by` is the card that causes it */
void SendCardToGraveyard(u32 location, u16 flags, u16 by) {
    if (by != LOCATION_NONE) {
        switch (LOCATION_CARD(by).race) {
            case TYPE_SPELL:
                flags |= CARD_MOVE_SOURCE_SPELL;
                break;
            case TYPE_TRAP:
                flags |= CARD_MOVE_SOURCE_TRAP;
                break;
        }
    }
    if (!IsCardMoveQueued(location)) {
        ActionQueue.moved_cards[ActionQueue.move_count] = location;
        ActionQueue.move_flags[ActionQueue.move_count] = flags;
        ActionQueue.moved_by[ActionQueue.move_count] = by;
        ActionQueue.move_count++;
    }
}
