#include "global.h"
#include "card_ids.h"
#include "game/activation_settings.h"

extern const u16 card_number_to_id[];

s32 ActsInDamageStep(u16 card) {
    switch (card_number_to_id[card]) {
        case CARD_ZONE_EATER:
        case CARD_SWORDSMAN_FROM_A_FOREIGN_LAND:
        case CARD_ORD_4657:
        case CARD_METALMORPH:
        case CARD_ORD_4695:
        case CARD_GRACEFUL_DICE:
        case CARD_SKULL_DICE:
        case CARD_REINFORCEMENTS:
        case CARD_CASTLE_WALLS:
        case CARD_RUSH_RECKLESSLY:
        case CARD_THE_RELIABLE_GUARDIAN:
        case CARD_SNAKE_FANG:
        case CARD_AQUA_CHORUS:
        case CARD_MASK_OF_WEAKNESS:
        case CARD_LIMITER_REMOVAL:
        case CARD_DEAL_OF_PHANTOM:
        case CARD_CURSE_OF_AGING:
        case CARD_PALADIN_OF_WHITE_DRAGON:
        case CARD_DISC_FIGHTER:
        case CARD_NINJA_GRANDMASTER_SASUKE:
        case CARD_SASUKE_SAMURAI_4:
        case CARD_THE_BIG_MARCH_OF_ANIMALS:
        case CARD_DRILLROID:
        case CARD_WINGED_KURIBOH_LV10:
        case CARD_RISING_ENERGY:
            return 1;
    }
    return 0;
}
