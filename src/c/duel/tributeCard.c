// flags: -O1
#include "global.h"
#include "game/duel.h"

s32 SendCardToGraveyard(s32, enum CardDestination, u16); /* extern */
s32 ProcessCardActions();                                /* extern */
s32 CleanupCardActions();                                /* extern */

void TributeCard(s32 player, s32 location, u16 source) {
    CleanupCardActions();
    SendCardToGraveyard(location, CARD_MOVE_BY(player & 1) | CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                        source);
    ProcessCardActions();
}
