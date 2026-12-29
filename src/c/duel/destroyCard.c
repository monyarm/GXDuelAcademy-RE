// flags: -O1
#include "global.h"
#include "game/duel.h"

s32 SendCardToGraveyard(s32, enum CardDestination, u16);
s32 ProcessCardActions();
s32 CleanupCardActions();

/* destroys the card at target (sends it to the Graveyard), on behalf of player's card at source */
void DestroyCard(s32 player, s32 target, u16 source) {
    CleanupCardActions();
    SendCardToGraveyard(target, CARD_MOVE_BY(player & 1) | CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                        source);
    ProcessCardActions();
}
