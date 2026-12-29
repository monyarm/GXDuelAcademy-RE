#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectTributeForLp(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated && IsTributingAllowed() && args->target_count == 2) {
        CleanupCardActions();
        for (i = 0; i <= 1; i++)
            SendCardToGraveyard(args->targets[i], CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
        ProcessCardActions();
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_AMAZON_ARCHER:
                InflictDamage(OPPONENT(args->player), 1200);
                break;
            case CARD_HYSTERIC_FAIRY:
                GainLifePoints(args->player, 1000);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
