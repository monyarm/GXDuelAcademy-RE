#include "global.h"
#include "game/card_list.h"

/* the command after the running one, LIST_COMMAND_TOGGLE_CARD when there is none; nothing calls this */
enum CardListCommand GetNextListCommand(void)
{
    if (CardListQueue.first == CardListQueue.end) {
        return LIST_COMMAND_TOGGLE_CARD;
    } else {
        s32 first = CardListQueue.first;
        u16 next = (first + 1) % 32;

        if (next == CardListQueue.end) return LIST_COMMAND_TOGGLE_CARD;
        return CardListQueue.commands[next].command;
    }
}
