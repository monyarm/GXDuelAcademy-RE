#include "global.h"
#include "game/card_list.h"

/* asks the card list to do something after what it was asked before */
void PushCardListCommand(u16 command, u16 a1, u16 a2, u16 a3) {
    u16 next;
    s32 end;

    if (CardListQueue.dialog_open) return;
    end = CardListQueue.end;
    end = (u16)((end + 1) % 32);
    next = end;
    if (next == CardListQueue.first) return;
    CardListQueue.commands[CardListQueue.end].command = command;
    CardListQueue.commands[CardListQueue.end].args[0] = a1;
    CardListQueue.commands[CardListQueue.end].args[1] = a2;
    CardListQueue.commands[CardListQueue.end].args[2] = a3;
    CardListQueue.end = next;
}
