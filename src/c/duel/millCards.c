#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);

void MillCards(u32 player, s32 count, u32 reason) {
    s32 i;

    CleanupCardActions();
    for (i = 0; i < count && i < Duelist[player].deck_count; i++)
        SendCardToGraveyard(Duelist[player].deck[i], 1, LOCATION_NONE);
    ProcessCardActions();
}
