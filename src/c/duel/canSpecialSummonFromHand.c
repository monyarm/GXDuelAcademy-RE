#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "card_predicates/no_own_summon_rule_cases.inc"
#include "card_predicates/summoned_by_banishing_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CanPlayerSpecialSummon(u32 player);
s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
s32 GetToonClass(u32 card);
s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, u32 first_only);
s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u16 source);
s32 CountEmptyFieldSlots(u32 player);
s32 CountMonsters(u32 player);
u16 CanTributeMagnetWarriors(u32 player, u32 source);
u16 CanSummonByBanishing(u32 player, u32 card);
u16 CanSummonArchlordZerato(u32 player);
u16 CanSummonMegarockDragon(u32 player);
u16 CanTributeLeviaDragonDaedalus(u32 player);
u16 CanTributeRedEyesBDragon(u32 player);
u16 CanTributeMonkFighter(u32 player);

/* by the rule in the card's own text */
s32 CanSpecialSummonFromHand(s32 player, s32 location) {
    u32 card = LOCATION_CARD(location).card;

    if (!CARD_STATS_IS_MONSTER(card_stats[card])) return 0;
    if (CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_RITUAL) return 0;
    if (CARD_STATS_CATEGORY(card_stats[card]) == CATEGORY_FUSION) return 0;
    if (!(u16)CanPlayerSpecialSummon(player)) return 0;
    if (!CanPayLifePoints(player, location, 0)) return 0;
    switch (GetToonClass(card)) {
        case 1:
        case 2:
            if (!CountCardInZones(CARD_TOON_WORLD, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                  STATE_IN_EFFECT | STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1))
                return 0;
            switch (LOCATION_CARD(location).level) {
                case 0 ... 4:
                    if (CountEmptyFieldSlots(player) > 0) return 1;
                    return 0;
                case 5:
                case 6:
                    if (CountOtherTributableMonsters(player, LOCATION_NONE, TRIBUTE_FOR_EFFECT,
                                                     LOCATION_NONE) > 0)
                        return 1;
                    return 0;
                default:
                    if (CountOtherTributableMonsters(player, LOCATION_NONE, TRIBUTE_FOR_EFFECT,
                                                     LOCATION_NONE) > 1)
                        return 1;
                    return 0;
            }
        case 3:
            return 0;
    }
    switch (card_number_to_id[card]) {
        case CARD_LA_JINN_THE_MYSTICAL_GENIE_OF_THE_LAMP:
            if (CountFaceUpInZones(CARD_ORD_5238, PLAYER_MASK(player), ZONE_MASK_MONSTER, 0) <= 0 ||
                NoEmptyFieldSlots(player))
                return 0;
            return 1;
        case CARD_VALKYRION_THE_MAGNA_WARRIOR:
            return CanTributeMagnetWarriors(player, location);
        case CARD_GRADIUS_OPTION:
            if (NoEmptyFieldSlots(player)) return 0;
            return (u16)CountFaceUpInZones(CARD_GRADIUS, PLAYER_MASK(player), ZONE_MASK_MONSTER, 1);
        case CARD_ORD_5222: /* a cut card without the ai record the others have: always refused */
            SUMMONED_BY_BANISHING_CASES
            if (NoEmptyFieldSlots(player)) return 0;
            return CanSummonByBanishing(player, card);
        case CARD_GILASAURUS:
            if (CountEmptyFieldSlots(player) > 0) return 1;
            return 0;
        case CARD_LAVA_GOLEM:
            if (Duelist[player].normal_summon_used) return 0;
            if (CountOtherTributableMonsters(OPPONENT(player), LOCATION_NONE, TRIBUTE_FOR_SPECIAL_SUMMON,
                                             location) > 1)
                return 1;
            return 0;
        case CARD_ARCHLORD_ZERATO:
            return CanSummonArchlordZerato(player);
        case CARD_ANDRO_SPHINX:
        case CARD_SPHINX_TELEIA:
            if (!CanPayLifePoints(player, location, 500) || NoEmptyFieldSlots(player)) return 0;
            return (u16)CountFaceUpInZones(CARD_PYRAMID_OF_LIGHT, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP, 1);
        case CARD_TRICKY:
            if (HasEmptyFieldSlots(player) && Duelist[player].hand_count > 1u && CountMonsters(player) <= 4)
                return 1;
            return 0;
        case CARD_RED_EYES_DARKNESS_DRAGON:
            return CanTributeRedEyesBDragon(player);
        case CARD_MEGAROCK_DRAGON:
            return CanSummonMegarockDragon(player);
        case CARD_MASTER_MONK:
            return CanTributeMonkFighter(player);
        case CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS:
            return CanTributeLeviaDragonDaedalus(player);
        case CARD_CYBER_DRAGON:
            if (!HasMonsters(player) && CountMonsters(OPPONENT(player)) > 0) return 1;
            return 0;
        case CARD_ELEMENTAL_HERO_BUBBLEMAN:
            if (HasEmptyFieldSlots(player) && LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_HAND &&
                Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].hand_count == 1)
                return 1;
            return 0;

            /* the original names these too, for the answer every other card gets; a new card needs no entry */
            NO_OWN_SUMMON_RULE_CASES
            return 0;
        case 5497: /* no such card; the original has an id from 5497 to 5500 here */
            break;
    }
    return 0;
}
