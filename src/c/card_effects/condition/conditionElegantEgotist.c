#include "global.h"
#include "card_ids.h"
#include "card_predicates/named_harpie_lady_cases.inc"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

#define COUNT_ON_FIELD(card)                                                    \
    +CountCardInZones(card, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER, \
                      STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 0)

s32 ConditionElegantEgotist(struct CardEffectArgs *args, s32 a1) {
    s32 count = 0;
    if ((u16)ConditionOnSummon(args, a1)) {
        count = NAMED_HARPIE_LADY_CARDS(COUNT_ON_FIELD);
        if (count != 0) return (u16)ConditionDeckHasMatch(args, a1);
    }
    return 0;
}
