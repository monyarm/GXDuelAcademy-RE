#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "card_predicates/trap_monster_cases.inc"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "tokens.h"

u16 IsTributingAllowed(void);

s32 CanTributeCard(s32 location, s32 tribute_for, u16 source) {
    if (location == LOCATION_NONE) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(location).zone) != ZONE_MONSTER) return 0;
    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
        switch (tribute_for) {
            case TRIBUTE_FOR_NORMAL_SUMMON:
                switch (LOCATION_CARD(location).card) {
                    case TOKEN_KURIBOH:
                    case TOKEN_SHEEP:
                    case TOKEN_ARMY_ANT:
                    case TOKEN_OJAMA:
                        return 0;
                }
                return 1;
            case TRIBUTE_FOR_EFFECT:
                if (source != LOCATION_NONE) switch (card_number_to_id[LOCATION_CARD(source).card]) {
                        case CARD_MAN_THRO_TRO:
                        case CARD_ORDER_TO_CHARGE:
                        case CARD_ORD_6048:
                        case CARD_ORD_6072:
                            return 0;
                    }
                return 1;
            case TRIBUTE_FOR_SPECIAL_SUMMON:
            case 4:
                return 1;
        }
        return 0;
    }
    if (!CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card])) {
        switch (card_number_to_id[LOCATION_CARD(location).card]) {
            TRAP_MONSTER_CASES
            break;
            default:
                return 0;
        }
    }
    if (source != LOCATION_NONE && !IS_TOKEN_SLOT((u16)LOCATION_SLOT(source))) {
        switch (card_number_to_id[LOCATION_CARD(source).card]) {
            case CARD_MAN_THRO_TRO:
                if (CARD_STATS_CATEGORY(card_stats[LOCATION_CARD(location).card]) != CATEGORY_NORMAL)
                    return 0;
                break;
            case CARD_ALTAR_FOR_TRIBUTE:
            case CARD_ULTIMATE_BASEBALL_KID:
                if (card_number_to_id[LOCATION_CARD(location).card] == CARD_DARK_MAGICIAN_OF_CHAOS) return 0;
                return 1;
        }
    }
    return IsTributingAllowed();
}
