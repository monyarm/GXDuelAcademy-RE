#include "global.h"
#include "game/duel.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"

void FusionSummonDialogue(s32 player, s32 kind, enum CardId card, u32 source) {
    if (kind == 18 && player == 0) {
        CountEffectCandidates(0, card, source);
        InitCardListScreen(0, 1, DuelState.chosen, LIST_CHOOSE);
        DuelState.list_step = 0;
        DuelState.overlay = OVERLAY_CARD_LIST;
    }
}
