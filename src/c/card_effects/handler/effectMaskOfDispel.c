#include "global.h"
#include "game/duel.h"
#include "game/card.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectMaskOfDispel(struct CardEffectArgs *args)
{
    if (!args->negated) {
        if (args->origin == ORIGIN_FACE_UP && args->event == STANDBY_PHASE) {
            u16 linked = LOCATION_CARD(args->location).link_target;
            switch (LOCATION_SLOT(LOCATION_CARD(linked).zone)) {
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    InflictDamage(LOCATION_PLAYER(LOCATION_CARD(linked).zone), 500);
                    break;
            }
        } else if (args->target_count == 1) {
            if (CanTargetMaskOfDispel(args, args->targets[0])) {
                QueueActionParams3(PLAYER_ACTION(args->player, ACTION_LINK_CARD), args->location,
                                   args->targets[0], CARD_LINK_WHILE_ON_FIELD);
            } else {
                CleanupCardActions();
                SendCardToGraveyard(args->location,
                                    CARD_MOVE_BY(args->player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    args->location);
                ProcessCardActions();
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
