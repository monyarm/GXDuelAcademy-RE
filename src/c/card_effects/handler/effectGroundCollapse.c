#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void QueueActionParams(enum Action action, u32 a, u32 b);
void QueueActionParams3(enum Action action, u32 a, u32 b, u32 c);

/* closes two empty Monster Card Zones, as long as the card stays */
enum EffectHandlerStep EffectGroundCollapse(struct CardEffectArgs *args)
{
    s32 i;
    u8 *targets;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    for (i = 0, targets = args->targets; i <= 1; i++) {
        u32 player = LOCATION_PLAYER(targets[i]);
        s32 zone = LOCATION_SLOT(targets[i]);

        if (DUEL_FIELD->select.field[player][zone] != LOCATION_NONE) return EFFECT_HANDLER_STEP_DONE;
        if (HAS_BIT(Duelist[player].blocked_monster_zones, zone)) return EFFECT_HANDLER_STEP_DONE;
    }
    for (i = 0; i <= 1; i++) {
        u8 *target = targets + i;

        QueueActionParams(PLAYER_ACTION(args->player, ACTION_BLOCK_MONSTER_ZONE), *target, 1);
        QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD_OR_ZONE), args->location, *target,
                           CARD_LINK_WHILE_ON_FIELD);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
