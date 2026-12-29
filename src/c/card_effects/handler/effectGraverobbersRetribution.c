#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectGraverobbersRetribution(struct CardEffectArgs *args)
{
    s32 i;
    s32 count;
    if (!args->negated)
        if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) {
            count = 0;
            for (i = 0; i < Duelist[OPPONENT(args->player)].removed_count; i++) {
                if ((u32)LOCATION_CARD(Duelist[OPPONENT(args->player)].removed[i]).race <= TYPE_REPTILE)
                    count++;
            }
            InflictDamage(OPPONENT(args->player), count * 100);
        }
    return EFFECT_HANDLER_STEP_DONE;
}
