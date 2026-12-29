#include "global.h"
#include "game/duel.h"
#include "game/card.h"
#include "game/effect_list.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectOjamaKing(struct CardEffectArgs *args)
{
    s32 i;
    if (!args->negated) {
        for (i = 0; i < args->target_count; i++) {
            s32 player = LOCATION_PLAYER(args->targets[i]);
            s32 zone = LOCATION_SLOT(args->targets[i]);
            if (DUEL_FIELD->select.field[player][zone] == LOCATION_NONE &&
                !HAS_BIT(Duelist[player].blocked_monster_zones, zone)) {
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_BLOCK_MONSTER_ZONE), args->targets[i],
                                  1);
                QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD_OR_ZONE), args->location,
                                   args->targets[i], CARD_LINK_WHILE_ON_FIELD);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
