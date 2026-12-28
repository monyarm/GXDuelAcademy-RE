#include "global.h"
#include "card_ids.h"
#include "card_predicates/named_harpie_lady_cases.inc"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionElegantEgotist(struct CardEffectArgs *args, s32 target) {
    s32 count = 0;
    if ((u16)ConditionOnSummon(args, target)) {
        count = NAMED_HARPIE_LADY_SUM(CountFaceUpMonstersOnField);
        if (count != 0) return (u16)ConditionDeckHasMatch(args, target);
    }
    return 0;
}
