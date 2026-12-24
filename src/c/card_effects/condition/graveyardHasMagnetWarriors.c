#include "global.h"
#include "card_ids.h"
#include "card_predicates/magnet_warrior_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* Alpha, Beta and Gamma The Magnet Warrior all in the graveyard (one bit each) */
s32 GraveyardHasMagnetWarriors(struct CardEffectArgs *args) {
    s32 found = 0;
    s32 i;
    SWITCH_CARDS_IN_PILE(i, args->player, graveyard) {
        MAGNET_WARRIOR_MARK_CASES(found)
    }
    if (found != MAGNET_WARRIOR_ALL) return 0;
    return 1;
}
