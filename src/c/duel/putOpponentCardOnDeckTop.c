#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"

extern const u16 card_number_to_id[];

/* returns 0 if it is not in the deck */
s32 PutOpponentCardOnDeckTop(enum CardId id) {
    s32 i, j;
    u32 location;

    for (i = 0; i < Duelist[1].deck_count; i++) {
        location = Duelist[1].deck[i];
        if (card_number_to_id[LOCATION_U8_CARD(location).card] == id) {
            for (j = i; j > 0; j--) Duelist[1].deck[j] = Duelist[1].deck[j - 1];
            Duelist[1].deck[0] = location;
            return 1;
        }
    }
    return 0;
}
