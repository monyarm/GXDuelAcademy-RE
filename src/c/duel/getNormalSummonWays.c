#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "card_predicates/can_be_normal_summoned_cases.inc"

s32 CountEmptyFieldSlots(u32 player);
s32 CountMonsters(u32 player);
s32 CountOtherTributableMonsters(u32 player, u32 except, u32 tribute_for, u32 source);
s32 GetToonClass(u32 card);
u16 CanPlayerNormalSummon(u32 player);
u16 HasAllThreeCutCards(u32 player);

/* enum NormalSummonWays of a monster in the hand */
u32 GetNormalSummonWays(u32 player, s32 location) {
    u32 card = LOCATION_CARD(location).card;
    u32 stats = card_stats[card];

    if (!CARD_STATS_IS_MONSTER(stats)) return 0;
    if (CARD_STATS_CATEGORY(stats) == CATEGORY_RITUAL) return 0;
    if (CARD_STATS_CATEGORY(stats) == CATEGORY_FUSION) return 0;
    switch (GetToonClass(card)) {
        case 1:
        case 2:
            return 0;
    }
    switch (card_number_to_id[card]) {
        CAN_BE_NORMAL_SUMMONED_CASES
        case CARD_LAVA_GOLEM:
        case CARD_THEINEN_THE_GREAT_SPHINX:
        case CARD_GEARFRIED_THE_SWORDMASTER:
            return 0;
        case CARD_CAVE_DRAGON:
            if (CountEmptyFieldSlots(player) <= 0) return 0;
            if (CountMonsters(player) > 0) return NORMAL_SUMMON_ALLOWED;
            if (!CanPlayerNormalSummon(player)) return NORMAL_SUMMON_ALLOWED;
            return NORMAL_SUMMON_ALLOWED | NORMAL_SUMMON_NOW;
        case CARD_ORD_4380:
            if (!HasAllThreeCutCards(player)) return 0;
            if (CanPlayerNormalSummon(player)) return NORMAL_SUMMON_ALLOWED;
            return NORMAL_SUMMON_ALLOWED;
    }
    switch (LOCATION_CARD(location).level) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
            if (CountEmptyFieldSlots(player) > 0) {
                if (!CanPlayerNormalSummon(player)) return NORMAL_SUMMON_ALLOWED;
                return NORMAL_SUMMON_ALLOWED | NORMAL_SUMMON_NOW;
            }
            break;
        case 5:
        case 6:
            if (CountOtherTributableMonsters(player, LOCATION_NONE, TRIBUTE_FOR_NORMAL_SUMMON,
                                             LOCATION_NONE) > 0) {
                if (!CanPlayerNormalSummon(player)) return NORMAL_SUMMON_ALLOWED;
                return NORMAL_SUMMON_ALLOWED | NORMAL_SUMMON_WITH_TRIBUTE;
            }
            break;
        default:
            if (CountOtherTributableMonsters(player, LOCATION_NONE, TRIBUTE_FOR_NORMAL_SUMMON,
                                             LOCATION_NONE) > 1) {
                if (!CanPlayerNormalSummon(player)) return NORMAL_SUMMON_ALLOWED;
                return NORMAL_SUMMON_ALLOWED | NORMAL_SUMMON_WITH_TRIBUTE;
            }
            break;
    }
    return 0;
}
