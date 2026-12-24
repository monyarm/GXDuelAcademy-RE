#include "global.h"
#include "structs/CardStats.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CanPlayerSpecialSummon(u32 player);
s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
s32 GetToonClass(u32 card);
s32 CountCardInZones(u16 card, u32 exclude, u16 players, u32 zones, u32 states, u32 flags);
s32 CountOtherTributableMonsters(u32 player, u32 location, u32 states, u16 exclude);
s32 CountEmptyFieldSlots(u32 player);
s32 CountMonsters(u32 player);
u16 CanTributeMagnetWarriors(u32 player, u32 source);
u16 CanAiSummonByBanishing(u32 player, u32 card);
u16 CanSummonArchlordZerato(u32 player);
u16 CanSummonMegarockDragon(u32 player);
u16 CanTributeLeviaDragonDaedalus(u32 player);
u16 CanTributeRedEyesBDragon(u32 player);
u16 CanTributeMonkFighter(u32 player);

/* whether a player can Special Summon a card by the rule in its own text */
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
                                  STATE_UNK_8 | STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1))
                return 0;
            switch ((s32)LOCATION_CARD(location).level) {
                case 0:
                case 1:
                case 2:
                case 3:
                case 4:
                    if (CountEmptyFieldSlots(player) > 0) return 1;
                    return 0;
                case 5:
                case 6:
                    if (CountOtherTributableMonsters(player, LOCATION_NONE, 3, LOCATION_NONE) > 0) return 1;
                    return 0;
                default:
                    if (CountOtherTributableMonsters(player, LOCATION_NONE, 3, LOCATION_NONE) > 1) return 1;
                    return 0;
            }
        case 3:
            return 0;
    }
    switch (card_number_to_id[card]) {
        case 5497: /* no such card; the original has an id from 5497 to 5500 here */
            break;
        /* Fusion and Ritual Monsters, and those a card effect has to Special Summon */
        case CARD_HARPIE_LADY_SISTERS:
        case CARD_ORD_4375:
        case CARD_METALZOA:
        case CARD_RED_EYES_BLACK_METAL_DRAGON:
        case CARD_DARK_SAGE:
        case CARD_FUSHI_NO_TORI:
        case CARD_DARK_DUST_SPIRIT:
        case CARD_MASTER_OF_DRAGON_SOLDIER:
        case CARD_F_G_D:
        case CARD_DARK_PALADIN:
        case CARD_MIRAGE_KNIGHT:
        case CARD_ORD_5700:
        case CARD_EXODIA_NECROSS:
        case CARD_DARK_MAGICIAN_KNIGHT:
        case CARD_TSUKUYOMI:
        case CARD_ORD_5868:
        case CARD_ORD_5925:
        case CARD_ORD_5929:
        case CARD_SPIRIT_OF_THE_PHARAOH:
        case CARD_THEINEN_THE_GREAT_SPHINX:
        case CARD_ANCIENT_GEAR_GOLEM:
        case CARD_ANCIENT_GEAR_BEAST:
        case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
        case CARD_ELEMENTAL_HERO_THUNDER_GIANT:
        case CARD_ORD_6368:
        case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
            return 0;
        case CARD_LA_JINN_THE_MYSTICAL_GENIE_OF_THE_LAMP:
            if (CountCardInZones(CARD_ORD_5238, LOCATION_NONE, PLAYER_MASK(player), ZONE_MASK_MONSTER,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0) <= 0 ||
                !CountEmptyFieldSlots(player))
                return 0;
            return 1;
        case CARD_VALKYRION_THE_MAGNA_WARRIOR:
            return CanTributeMagnetWarriors(player, location);
        case CARD_GRADIUS_OPTION:
            if (!CountEmptyFieldSlots(player)) return 0;
            return (u16)CountCardInZones(CARD_GRADIUS, LOCATION_NONE, PLAYER_MASK(player), ZONE_MASK_MONSTER,
                                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1);
        case CARD_ORD_5222:
        case CARD_SOUL_OF_PURITY_AND_LIGHT:
        case CARD_SPIRIT_OF_FLAMES:
        case CARD_AQUA_SPIRIT:
        case CARD_THE_ROCK_SPIRIT:
        case CARD_GARUDA_THE_WIND_SPIRIT:
        case CARD_INFERNO:
        case CARD_FENRIR:
        case CARD_GIGANTES:
        case CARD_SILPHEED:
        case CARD_CHAOS_SORCERER:
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:
        case CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END:
            if (!CountEmptyFieldSlots(player)) return 0;
            return CanAiSummonByBanishing(player, card);
        case CARD_GILASAURUS:
            if (CountEmptyFieldSlots(player) > 0) return 1;
            return 0;
        case CARD_LAVA_GOLEM:
            if (Duelist[player].unk_2AA5_2) return 0;
            if (CountOtherTributableMonsters(OPPONENT(player), LOCATION_NONE, 2, location) > 1) return 1;
            return 0;
        case CARD_ARCHLORD_ZERATO:
            return CanSummonArchlordZerato(player);
        case CARD_ANDRO_SPHINX:
        case CARD_SPHINX_TELEIA:
            if (!CanPayLifePoints(player, location, 500) || !CountEmptyFieldSlots(player)) return 0;
            return (u16)CountCardInZones(CARD_PYRAMID_OF_LIGHT, LOCATION_NONE, PLAYER_MASK_BOTH,
                                         ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE,
                                         1);
        case CARD_TRICKY:
            if (CountEmptyFieldSlots(player) && Duelist[player].hand_count > 1u && CountMonsters(player) <= 4)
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
            if (!CountMonsters(player) && CountMonsters(OPPONENT(player)) > 0) return 1;
            return 0;
        case CARD_ELEMENTAL_HERO_BUBBLEMAN:
            if (CountEmptyFieldSlots(player) && LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_HAND &&
                Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].hand_count == 1)
                return 1;
            return 0;
    }
    return 0;
}
