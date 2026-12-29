// flags: -O1
#include "global.h"
#include "game/duel.h"

s32 SendCardToGraveyard(s32, enum CardDestination, u16); /* extern */
s32 ProcessCardActions();                                /* extern */
s32 CleanupCardActions();                                /* extern */

void MoveCardToHand(s32 player, s32 location, u16 source) {
    CleanupCardActions();
    SendCardToGraveyard(location, CARD_MOVE_BY(player & 1) | CARD_DESTINATION_HAND, source);
    ProcessCardActions();
}
