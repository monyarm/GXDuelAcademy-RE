#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/Duelist.h"

/* old_agbcc emits the Duelist base and 0x5656 as two pool words for a struct member;
   pointer arithmetic folds them into one. The address is TargetSelect.unk_46. */
struct DuelistOverlay
{
    u8 pad[0x5656];
    u16 target_select_unk_46;
};

s32 EffectSasukeSamurai4(struct CardEffectArgs *args) {
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        if (EffectContext.handler_step == EFFECT_HANDLER_STEP_START) {
            SetTargetSelectRequest(args->player, 21, 0, 0);
            return EFFECT_HANDLER_STEP_127;
        }
        if (((struct DuelistOverlay *)&Duelist)->target_select_unk_46)
            DestroyCard(args->player, args->unk_6, args->location);
    }
    return 0;
}
