#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* sets the last word of a card's flags, with the bits its kind of Continuous card always has */
void F_0800F7D8(s32 location, u32 flags) {
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_NIGHTMARE_WHEEL:
        case CARD_BURNING_LAND:
        case CARD_BLIND_DESTRUCTION:
        case CARD_NEEDLE_WALL:
        case CARD_DANGEROUS_MACHINE_TYPE_6:
            flags |= 4;
            break;
        case CARD_BOTTOMLESS_SHIFTING_SAND:
            flags |= 4;
        case CARD_DESTINY_BOARD:
        case CARD_THE_FIRST_SARCOPHAGUS:
            flags |= 32;
            break;
    }
    LOCATION_CARD(location).flags[4] = flags;
}
