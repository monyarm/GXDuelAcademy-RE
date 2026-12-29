#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
EffectHandlerStep16 EffectArchlordZerato(struct CardEffectArgs *args, u32 target) {
    if (!args->negated && DUEL_FIELD->select.field[args->player][ZONE_FIELD] != LOCATION_NONE &&
        LOCATION_CARD(DUEL_FIELD->select.field[args->player][ZONE_FIELD]).face_up &&
        card_number_to_id[LOCATION_CARD(DUEL_FIELD->select.field[args->player][ZONE_FIELD]).card] ==
            CARD_THE_SANCTUARY_IN_THE_SKY)
        return (EffectHandlerStep16)EffectRaigeki(args, target);
    return EFFECT_HANDLER_STEP_DONE;
}
