#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

// used only by cut card 4991 (Earthshaker); names from the Konami card id (YGOPRODeck)
s32 SelectTargetCut4991(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            SetTargetSelectRequest(args->player, 13, 0, 0);
            EffectContext.select_target_step++;
            return 0;
        case 1:
        case 2:
        case 3:
        case 4:
            EffectContext.select_target_step++;
            return 0;
        case 5:
            SetTargetSelectRequest(OPPONENT(args->player), 14, DUEL_FIELD->select.answers[0],
                                   DUEL_FIELD->select.answers[1]);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DUEL_FIELD->select.answers[0] + 1);
    return 1;
}
