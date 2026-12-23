#include "global.h"
#include "structs/MapMenu.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/Duelist.h"

extern const u16 card_number_to_id[];

/* whether a player holds all five pieces of Exodia */
s32 CheckExodiaPieces(s32 player) {
    s32 pieces = 0;
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        switch (card_number_to_id[LOCATION_CARD(Duelist[player].hand[i]).card]) {
            case CARD_RIGHT_LEG_OF_THE_FORBIDDEN_ONE:
                pieces |= MASK_BIT(0);
                break;
            case CARD_LEFT_LEG_OF_THE_FORBIDDEN_ONE:
                pieces |= MASK_BIT(1);
                break;
            case CARD_RIGHT_ARM_OF_THE_FORBIDDEN_ONE:
                pieces |= MASK_BIT(2);
                break;
            case CARD_LEFT_ARM_OF_THE_FORBIDDEN_ONE:
                pieces |= MASK_BIT(3);
                break;
            case CARD_EXODIA_THE_FORBIDDEN_ONE:
                pieces |= MASK_BIT(4);
                break;
        }
    }
    if (pieces == 31) return 1;
    return 0;
}
