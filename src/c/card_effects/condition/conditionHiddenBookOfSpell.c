#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionHiddenBookOfSpell(struct CardEffectArgs *args) {
    if (DUEL_FIELD->select.turn_player != args->player) return 0;
    if (CountEffectCandidates(args->player, CARD_HIDDEN_BOOK_OF_SPELL, 0xFFFF) <= 1) return 0;
    return 1;
}
