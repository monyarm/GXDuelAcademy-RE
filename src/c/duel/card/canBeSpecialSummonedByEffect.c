#include "global.h"
#include "card_ids.h"
#include "card_predicates/is_spirit_monster_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"

u16 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);

s32 CanBeSpecialSummonedByEffect(s32 player, s32 location) {
    switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card])) {
        case TYPE_SPELL:
        case TYPE_TRAP:
            return 0;
    }
    switch (CARD_STATS_CATEGORY(card_stats[LOCATION_CARD(location).card])) {
        case CATEGORY_FUSION:
        case CATEGORY_RITUAL:
            return 0;
    }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        IS_SPIRIT_MONSTER_CASES
        return 0;
        case CARD_ORD_4062:
        case CARD_ORD_4063:
        case CARD_HARPIE_LADY_SISTERS:
        case CARD_ORD_4073:
        case CARD_ORD_4375:
        case CARD_ORD_4380:
        case CARD_ORD_5097:
        case CARD_LAVA_GOLEM:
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
        case CARD_SPIRIT_OF_THE_PHARAOH:
        case CARD_ORD_6100:
        case CARD_ORD_6107:
        case CARD_ORD_6166:
        case CARD_GEARFRIED_THE_SWORDMASTER:
        case CARD_ANCIENT_GEAR_GOLEM:
        case CARD_ANCIENT_GEAR_BEAST:
        case CARD_MEGAROCK_DRAGON:
        case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_ORD_6368:
        case CARD_ORD_6405:
            return 0;
        case CARD_WINGED_KURIBOH_LV10:
        case CARD_ORD_6456:
        case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
            return 0;
        case CARD_MANGA_RYU_RAN:
        case CARD_TOON_MERMAID:
        case CARD_TOON_SUMMONED_SKULL:
        case CARD_BLUE_EYES_TOON_DRAGON:
        case CARD_TOON_DARK_MAGICIAN_GIRL:
            return CountCardInZones(CARD_TOON_WORLD, LOCATION_NONE, 1 << player, ZONE_MASK_SPELL_TRAP,
                                    STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1);
    }
    return 1;
}
