#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectChaosSorcerer(struct CardEffectArgs *args)
{
    if (args->target_count == 1 && CanTargetFaceUpMonster(args, args->targets[0]))
        BanishCard(args->player, args->targets[0], LOCATION_CARD(args->location).card);
    QueueUseOncePerTurnEffect(args->location);
    return EFFECT_HANDLER_STEP_DONE;
}
