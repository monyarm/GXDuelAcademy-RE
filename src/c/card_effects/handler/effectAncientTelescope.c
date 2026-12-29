#include "global.h"
#include "game/duel.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectAncientTelescope(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                StartEffectCardList(EFFECT_LIST_EMPTY, 0);
                for (i = 0; i < Duelist[OPPONENT(args->player)].deck_count && i <= 4; i++)
                    AddLocationToCardList(Duelist[OPPONENT(args->player)].deck[i]);
                InitCardListScreen(0, i, DuelState.chosen, LIST_SHOWN);
                DuelState.list_step = 0;
                DuelState.overlay = OVERLAY_CARD_LIST;
                return EFFECT_HANDLER_STEP_10;
        }
    }
    return 0;
}
