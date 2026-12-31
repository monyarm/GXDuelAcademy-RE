#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 IsUnionMonster(u16 card);
s32 IsTributingAllowed(void);
s32 CanPlayerSpecialSummon(u32 player);
s32 CountLinkedCardsNamed(s32 location, CardId16 card, s32 check_negated, s32 link_kinds);

/* whether the monster has an effect its player may use in a Main Phase */
s32 CanActivateMonsterEffect(u32 player, u32 location) {
    u16 card = LOCATION_CARD((s32)location).card;

    if (IsUnionMonster(card)) return 1;
    switch (card_number_to_id[LOCATION_CARD((s32)location).card]) {
        case CARD_TIME_WIZARD:
        case CARD_CATAPULT_TURTLE:
        case CARD_MONSTER_EYE:
        case CARD_BLAST_JUGGLER:
        case CARD_CYBER_STEIN:
        case CARD_GALE_DOGRA:
        case CARD_CANNON_SOLDIER:
        case CARD_RELINQUISHED:
        case CARD_THOUSAND_EYES_RESTRICT:
        case CARD_BARREL_DRAGON:
        case CARD_HANNIBAL_NECROMANCER:
        case CARD_GEAR_GOLEM_THE_MOVING_FORTRESS:
        case CARD_KARATE_MAN:
        case CARD_VALKYRION_THE_MAGNA_WARRIOR:
        case CARD_INJECTION_FAIRY_LILY:
        case CARD_WOODLAND_SPRITE:
        case CARD_AMAZON_ARCHER:
        case CARD_HYSTERIC_FAIRY:
        case CARD_THE_FORGIVING_MAIDEN:
        case CARD_JOWGEN_THE_SPIRITUALIST:
        case CARD_BAZOO_THE_SOUL_EATER:
        case CARD_THROWSTONE_UNIT:
        case CARD_EXILED_FORCE:
        case CARD_GRAY_WING:
        case CARD_TOON_CANNON_SOLDIER:
        case CARD_GRAVEKEEPERS_CANNONHOLDER:
        case CARD_Y_DRAGON_HEAD:
        case CARD_XY_DRAGON_CANNON:
        case CARD_Z_METAL_TANK:
        case CARD_XYZ_DRAGON_CANNON:
        case CARD_PITCH_DARK_DRAGON:
        case CARD_ZOMBIE_TIGER:
        case CARD_DES_DENDLE:
        case CARD_PALADIN_OF_WHITE_DRAGON:
        case CARD_XZ_TANK_CANNON:
        case CARD_YZ_TANK_DRAGON:
        case CARD_SKILLED_WHITE_MAGICIAN:
        case CARD_SKILLED_DARK_MAGICIAN:
        case CARD_MAGICAL_MARIONETTE:
        case CARD_BREAKER_THE_MAGICAL_WARRIOR:
        case CARD_MAGICAL_SCIENTIST:
        case CARD_ROYAL_MAGICAL_LIBRARY:
        case CARD_TRIBE_INFECTING_VIRUS:
        case CARD_KOITSU:
        case CARD_LEGENDARY_FLAME_LORD:
        case CARD_DARK_MASTER_ZORC:
        case CARD_CHAOS_SORCERER:
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
        case CARD_ANTI_AIRCRAFT_FLOWER:
        case CARD_LEVIA_DRAGON_DAEDALUS:
        case CARD_BLOWBACK_DRAGON:
        case CARD_LADY_NINJA_YAE:
        case CARD_ARCHLORD_ZERATO:
        case CARD_SAND_GAMBLER:
        case CARD_MAN_THRO_TRO:
        case CARD_RED_EYES_B_CHICK:
        case CARD_ULTIMATE_BASEBALL_KID:
        case CARD_THE_CREATOR:
        case CARD_THE_CREATOR_INCARNATE:
        case CARD_HOMUNCULUS_THE_ALCHEMIC_BEING:
        case CARD_CASTLE_GATE:
        case CARD_BLAST_MAGICIAN:
        case CARD_ABARE_USHIONI:
        case CARD_GATLING_DRAGON:
        case CARD_KAIBAMAN:
        case CARD_RESHEF_THE_DARK_BEING:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS:
        case CARD_PATROID:
        case CARD_WINGED_KURIBOH_LV10:
        case CARD_B_E_S_CRYSTAL_CORE:
        case CARD_D_D_M_DIFFERENT_DIMENSION_MASTER:
            return 1;
        case CARD_RED_EYES_B_DRAGON:
        case CARD_ORD_4372:
        case CARD_ZOA: {
            s32 stronger = 0;
            s32 equip = 0;
            s32 i;

            switch (card_number_to_id[card]) {
                case CARD_ORD_4372:
                    stronger = CARD_ORD_4375;
                    equip = CARD_ORD_4658;
                    break;
                case CARD_RED_EYES_B_DRAGON:
                    stronger = CARD_RED_EYES_BLACK_METAL_DRAGON;
                    equip = CARD_METALMORPH;
                    break;
                case CARD_ZOA:
                    stronger = CARD_METALZOA;
                    equip = CARD_METALMORPH;
                    break;
            }
            /* it may be tributed for its metal form in the deck */
            if (stronger && equip && IsTributingAllowed() && CanPlayerSpecialSummon(player) &&
                CountLinkedCardsNamed(location, equip, 1, MASK_BIT(CARD_LINK_EQUIP)))
                for (i = 0; i < Duelist[player].deck_count; i++)
                    if (card_number_to_id[LOCATION_CARD(Duelist[player].deck[i]).card] == stronger) return 1;
            return 0;
        }
        default:
            return 0;
    }
    return 1;
}
