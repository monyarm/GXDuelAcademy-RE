#include "global.h"
#include "card_ids.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CannotBeSpecialSummoned(u16 card);

s32 CanSpecialSummonFromGraveyard(s32 player, u16 location) {
    s32 card = LOCATION_CARD(location).card;
    switch (card_number_to_id[card]) {
        IS_SPIRIT_MONSTER_CASES
        case CARD_ORD_4375:
        case CARD_ORD_5097:
        case CARD_MASTER_OF_DRAGON_SOLDIER:
        case CARD_F_G_D:
        case CARD_DARK_PALADIN:
        case CARD_MIRAGE_KNIGHT:
        case CARD_ORD_5700:
        case CARD_EXODIA_NECROSS:
        case CARD_DARK_MAGICIAN_KNIGHT:
        case CARD_ORD_5868:
        case CARD_ORD_5925:
        case CARD_ORD_5929:
        case CARD_ARCHLORD_ZERATO:
        case CARD_ORD_5996:
        case CARD_SPIRIT_OF_THE_PHARAOH:
        case CARD_ORD_6082:
        case CARD_ORD_6086:
        case CARD_ORD_6100:
        case CARD_ORD_6107:
        case CARD_ORD_6166:
        case CARD_GEARFRIED_THE_SWORDMASTER:
        case CARD_RED_EYES_DARKNESS_DRAGON:
        case CARD_ORD_6293:
        case CARD_ANCIENT_GEAR_GOLEM:
        case CARD_ANCIENT_GEAR_BEAST:
        case CARD_MEGAROCK_DRAGON:
        case CARD_MASTER_MONK:
        case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_ORD_6368:
        case CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS:
        case CARD_WINGED_KURIBOH_LV10:
        case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
            return 0;
        case CARD_ORD_5301:
        case CARD_ORD_5489:
        case CARD_XY_DRAGON_CANNON:
        case CARD_XYZ_DRAGON_CANNON:
        case CARD_XZ_TANK_CANNON:
        case CARD_YZ_TANK_DRAGON:
        case CARD_ANDRO_SPHINX:
        case CARD_SPHINX_TELEIA:
        case CARD_THE_CREATOR:
            if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_GRAVEYARD) return 0;
            break;
        case CARD_LAVA_GOLEM:
            if (Duelist[player].normal_summon_used) return 0;
            break;
    }
    if (CannotBeSpecialSummoned(LOCATION_CARD(location).card))
        return TestCardFlagAt(location, CARD_FLAG_PROPERLY_SUMMONED);
    return 1;
}
