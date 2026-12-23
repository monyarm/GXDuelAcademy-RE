#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CostDiscardOne(struct CardEffectArgs *args) {
    s32 count = 1;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_XYZ_DRAGON_CANNON:
        case CARD_LIGHTNING_VORTEX:
        case CARD_MAGIC_JAMMER:
        case CARD_TRIBUTE_TO_THE_DOOMED:
        case CARD_RAIGEKI_BREAK:
        case CARD_GRAY_WING:
        case CARD_CURSE_OF_AGING:
        case CARD_NON_AGGRESSION_AREA:
        case CARD_XY_DRAGON_CANNON:
        case CARD_ORD_5729:
        case CARD_DARK_PALADIN:
        case CARD_YZ_TANK_DRAGON:
        case CARD_XZ_TANK_CANNON:
        case CARD_TRIBE_INFECTING_VIRUS:
        case CARD_ORD_5727:
        case CARD_A_FEATHER_OF_THE_PHOENIX:
        case CARD_MONSTER_REINCARNATION:
        case CARD_DIVINE_WRATH:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_RISING_ENERGY:
            count = 1;
            break;
        case CARD_ORD_4902:
            count = 2;
            break;
        case CARD_FINAL_DESTINY:
            count = 5;
            break;
    }
    if (count > 0) PromptDiscard(args->player, count, 0, 0);
    return 1;
}
