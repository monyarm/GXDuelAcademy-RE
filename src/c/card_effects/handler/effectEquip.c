#include "global.h"

#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectEquip(struct CardEffectArgs *args, s32 target, s32 unused1, s32 unused2)
{

    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return EFFECT_HANDLER_STEP_DONE;
    if (!LOCATION_CARD(args->location).face_up) return EFFECT_HANDLER_STEP_DONE;
    if (args->target_count == 0) return EFFECT_HANDLER_STEP_DONE;
    if (LOCATION_SLOT(LOCATION_CARD(args->targets[0]).zone) == ZONE_MONSTER &&
        LOCATION_CARD(args->targets[0]).face_up) {

        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_ORD_4806:
            case CARD_SCROLL_OF_BEWITCHMENT:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE), args->location,
                                  args->targets[1]);
                break;
            case CARD_ORD_4877:
            case CARD_ORD_4890:
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_RESET_TURN_COUNTER), args->location);
                break;
        }
        EquipCard(args->player, args->location, args->targets[0]);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
