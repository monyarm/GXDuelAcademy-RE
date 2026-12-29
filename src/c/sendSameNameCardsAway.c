#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
void CleanupCardActions(void);
void ProcessCardActions(void);
s32 IsSameNameCard(u32 card, u32 other);
void SendCardToGraveyard(u32 location, enum CardDestination destination, u32 source);

/* from the whole deck: removes them from play */
void SendSameNameCardsAway(u32 player, u16 card) {
    s32 i;

    CleanupCardActions();
    for (i = 0; i < Duelist[player].deck_count; i++) {
        u8 location = Duelist[player].deck[i];

        if (IsSameNameCard(LOCATION_U8_CARD(location).card, card))
            SendCardToGraveyard(location, CARD_DESTINATION_REMOVED, LOCATION_NONE);
    }
    ProcessCardActions();
}
