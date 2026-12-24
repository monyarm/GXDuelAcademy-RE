#include "global.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"

/* all five pieces of Exodia are in the player's Graveyard, Exodia Necross is in the hand */
s32 ConditionContractWithExodia(struct CardEffectArgs *args, u32 target) {
    s32 found = 0;
    s32 i;

    SWITCH_CARDS_IN_PILE(i, args->player, graveyard) {
        EXODIA_PIECE_MARK_CASES(found)
    }
    if (found != EXODIA_PIECE_ALL) return 0;
    if (!ConditionOnSummon(args, target)) return 0;
    SWITCH_CARDS_IN_PILE(i, args->player, hand) {
        case CARD_EXODIA_NECROSS:
            return 1;
    }
    return 0;
}
