#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 Random(void);

/* discards cards of the hand by chance: no two of the answers are the same */
s32 DiscardRandomHandCards(u32 player, u32 unused, s32 count) {
    s32 i, j, found;
    s32 cards = 0;

    for (i = 0; i < count && i < Duelist[player].hand_count; i++) {
        do {
            DUEL_FIELD->select.answers[cards] = Duelist[player].hand[Random() % Duelist[player].hand_count];
            found = 0;
            for (j = 0; j < cards && !found; j++)
                if (DUEL_FIELD->select.answers[cards] == DUEL_FIELD->select.answers[j]) found = 1;
        } while (found);
        cards++;
    }
    CleanupCardActions();
    for (i = 0; i < cards; i++)
        SendCardToGraveyard(DUEL_FIELD->select.answers[i], CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
    ProcessCardActions();
    return 1;
}
