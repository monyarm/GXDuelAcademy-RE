#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
s32 EffectDestroyAndDamage(struct CardEffectArgs *args) {
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (args->target_count == 1) {
                    u8 location = args->targets[0];
                    if (CallCanTarget(args, location)) {
                        SelectEffectTarget(args, location);
                        AddEffectTargetU16(args, LOCATION_CARD(location).atk);
                        DestroyCard(args->player, location, args->location);
                        return EFFECT_HANDLER_STEP_127;
                    }
                }
                break;
            case EFFECT_HANDLER_STEP_127:
                switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                    case CARD_RING_OF_DESTRUCTION:
                        InflictDamage(OPPONENT(args->player), ((u8 *)args)[12] << 8 | ((u8 *)args)[11]);
                        InflictDamage(args->player, ((u8 *)args)[12] << 8 | ((u8 *)args)[11]);
                        break;
                    case CARD_OFFERINGS_TO_THE_DOOMED:
                        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SKIP_DRAW), 1,
                                          ACTION_REFRESH_SELECTED_CARD);
                        break;
                    case CARD_DESTRUCTION_RING:
                        InflictDamage(OPPONENT(args->player), 1000);
                        InflictDamage(args->player, 1000);
                        break;
                }
                break;
        }
    }
    return 0;
}
