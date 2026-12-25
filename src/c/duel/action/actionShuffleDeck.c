#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void ShuffleZone(u32 player, u32 zone);
void SendPlayerDeck(u32 player);

/* in a link duel the other side gets the new order */
void ActionShuffleDeck(void) {
    u16 player = ACTION_PLAYER();

    switch (ActionQueue.step) {
        case 0:
            if (Duelist[player].deck_count == 0) ActionQueue.running = 0;
            else {
                ActionQueue.unk_90D_7 = 0;
                ActionQueue.unk_90E_6 = 0;
                ActionQueue.unk_90F_5 = 0;
                ActionQueue.step++;
                ShuffleZone(player, ZONE_DECK);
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
            if (DuelEngine.send_deck) ActionQueue.running = 0;
            break;
        default:
            ActionQueue.running = 0;
            break;
    }
}
