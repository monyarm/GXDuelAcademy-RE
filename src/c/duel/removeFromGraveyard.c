#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* takes a card out of its Graveyard and moves those behind it up */
void RemoveFromGraveyard(s32 location) {
    u8 player = LOCATION_PLAYER(location);
    u16 index = LOCATION_CARD(location).zone_index & 127;
    u16 count;

    for (; index < Duelist[player].graveyard_count - 1; index++) {
        Duelist[player].graveyard[index] = Duelist[player].graveyard[index + 1];
        LOCATION_CARD(Duelist[player].graveyard[index]).zone_index = index;
    }
    count = Duelist[player].graveyard_count - 1;
    Duelist[player].graveyard_count = count;
}
