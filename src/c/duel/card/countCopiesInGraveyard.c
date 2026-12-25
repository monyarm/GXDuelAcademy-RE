#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CountCopiesInGraveyard(s32 player, s32 id) {
    s32 count = 0;
    s32 i;

    for (i = 0; i < Duelist[player].graveyard_count; i++) {
        if (card_number_to_id[LOCATION_CARD(Duelist[player].graveyard[i]).card] == id) count++;
    }
    return count;
}
