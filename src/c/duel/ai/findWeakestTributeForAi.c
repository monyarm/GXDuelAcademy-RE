#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u16 source);

/* the player 1 monster with the lowest ATK below `limit` that can be tributed, except the one at `except`;
   Sangan and Witch of the Black Forest count as 0 ATK. LOCATION_NONE if there is none */
s32 FindWeakestTributeForAi(s32 limit, u32 tribute_for, u32 source, s32 except) {
    s32 lowest = limit;
    u32 found = LOCATION_NONE;
    s32 i;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[1][i];
        if (location != LOCATION_NONE && location != except &&
            CanTributeCard(location, tribute_for, source)) {
            u32 at = location;
            u16 card = LOCATION_CARD(at).card;
            s32 atk = (u16)LOCATION_CARD(at).atk;
            enum CardId id = card_number_to_id[card];
            if (id == CARD_SANGAN || id == CARD_WITCH_OF_THE_BLACK_FOREST) {
                lowest = 0;
                found = at;
            }
            if (atk < lowest) {
                lowest = atk;
                found = at;
            }
        }
    }
    return found;
}
