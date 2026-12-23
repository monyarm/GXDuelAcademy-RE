#include "global.h"
#include "structs/TextState.h"
#include "structs/Duelist.h"
#include "card_ids.h"
extern const u16 card_number_to_id[];

/* moves a card (enum CardId) of the opponent's deck to its top; 0 if it is not there */
s32 MoveCardToDeckTop(u32 id) {
    s32 i, j;
    u32 location;

    for (i = 0; i < Duelist[1].deck_count; i++) {
        location = Duelist[1].deck[i];
        if (card_number_to_id[Duelist[location >> 7].cards[location & 127].card] == id) {
            for (j = i; j > 0; j--) Duelist[1].deck[j] = Duelist[1].deck[j - 1];
            Duelist[1].deck[0] = location;
            return 1;
        }
    }
    return 0;
}
