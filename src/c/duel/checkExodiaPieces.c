#include "global.h"
#include "card_ids.h"
#include "card_predicates/exodia_piece_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

/* whether a player holds all five pieces of Exodia */
s32 CheckExodiaPieces(s32 player) {
    s32 pieces = 0;
    s32 i;

    SWITCH_CARDS_IN_PILE(i, player, hand) {
        EXODIA_PIECE_MARK_CASES(pieces)
    }
    if (pieces == EXODIA_PIECE_ALL) return 1;
    return 0;
}
