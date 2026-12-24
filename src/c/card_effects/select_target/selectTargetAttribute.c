#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetAttribute(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_DNA_TRANSPLANT:
                    SetTargetSelectRequest(args->player, REQUEST_ATTRIBUTE, 255, 0);
                    break;
                case CARD_HOMUNCULUS_THE_ALCHEMIC_BEING:
                    SetTargetSelectRequest(args->player, REQUEST_ATTRIBUTE, 255,
                                           LOCATION_CARD(args->location).attribute);
                    break;
            }
            EffectContext.select_target_step++;
            return 0;
        default:
            return AddEffectTarget(args, DUEL_FIELD->select.answers[0]);
    }
}
