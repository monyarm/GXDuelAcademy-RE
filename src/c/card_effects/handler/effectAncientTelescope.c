#include "global.h"
#include "game/duel.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectAncientTelescope(struct CardEffectArgs *args) {
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                ClearZoneEffects(6, 0);
                for (i = 0; i < Duelist[OPPONENT(args->player)].deck_count && i <= 4; i++)
                    RemoveCardFromEffectRegister(Duelist[OPPONENT(args->player)].deck[i]);
                InitEffectDialogue(0, i, DuelState.chosen, 0);
                DuelState.unk_1C_30 = 0;
                DuelState.unk_20_0 = 0;
                DuelState.unk_0_0 = 2;
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
