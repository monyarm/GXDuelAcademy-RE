#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void ShuffleDeck(u32 player, u32 rounds);
void SendPlayerDeck(u32 player);

/* in a link duel the other side gets the new order */
void ActionShuffleDeck(void) {
    u16 player = ACTION_PLAYER();

    switch (ActionQueue.step) {
        case 0:
            if (Duelist[player].deck_count == 0) ActionQueue.running = 0;
            else {
                ActionQueue.unused_90D_7 = 0;
                ActionQueue.unused_90E_6 = 0;
                ActionQueue.unused_90F_5 = 0;
                ActionQueue.step++;
                ShuffleDeck(player, 12);
                StartCardAnimation(NULL, CARD_ANIMATION_SHUFFLE + player);
            }
            break;
        case 1:
            if (SysState.duel_linked && !DUEL_FIELD->select.turn_player) {
                SendPlayerDeck(player);
                ActionQueue.step = 10;
            } else ActionQueue.running = 0;
            break;
        case 10:
            if (DuelEngine.deck_delivered) ActionQueue.running = 0;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
