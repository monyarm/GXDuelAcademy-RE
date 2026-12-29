#include "global.h"
#include "game/card_list.h"

/* asks the card list to do something after what it was asked before */
void PushCardListCommand(CardListCommand16 command, u16 first_arg, u16 second_arg, u16 third_arg) {
    u16 next;
    s32 end;

    if (CardListQueue.dialog_open) return;
    end = CardListQueue.end;
    end = (u16)((end + 1) % 32);
    next = end;
    if (next == CardListQueue.first) return;
    CardListQueue.commands[CardListQueue.end].command = command;
    CardListQueue.commands[CardListQueue.end].args[0] = first_arg;
    CardListQueue.commands[CardListQueue.end].args[1] = second_arg;
    CardListQueue.commands[CardListQueue.end].args[2] = third_arg;
    CardListQueue.end = next;
}
