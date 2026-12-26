#include "global.h"
#include "game/duel.h"

void MoveCardToGraveyard(u32 a0, u32 a1, u16 a2) {
    CleanupCardActions();
    SendCardToGraveyard(a1, CARD_MOVE_BY(a0 & 1) | CARD_DESTINATION_GRAVEYARD, a2);
    ProcessCardActions();
}
