#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

void F_08010060(u32 player, u32 zone);
void SendPlayerDeck(u32 player);

/* shuffles the Deck of a player; in a link duel the other side gets the new order */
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
                F_08010060(player, ZONE_DECK);
                F_0800A3E0(NULL, player + 4);
            }
            break;
        case 1:
            if (SysState.unk_208_3 && !DUEL_FIELD->select.turn_player) {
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
