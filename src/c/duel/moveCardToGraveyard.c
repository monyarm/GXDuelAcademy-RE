#include "global.h"
#include "game/duel.h"

void MoveCardToGraveyard(u32 player, u32 location, u16 source) {
    CleanupCardActions();
    SendCardToGraveyard(location, CARD_MOVE_BY(player & 1) | CARD_DESTINATION_GRAVEYARD, source);
    ProcessCardActions();
}
