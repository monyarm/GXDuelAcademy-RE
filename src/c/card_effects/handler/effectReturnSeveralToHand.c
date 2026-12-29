#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectReturnSeveralToHand(struct CardEffectArgs *args)
{
    s32 i;
    s32 limit = 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_PENGUIN_SOLDIER:
            limit = 2;
            break;
        case CARD_HADE_HANE:
            limit = 3;
            break;
    }
    if (!args->negated) {
        CleanupCardActions();
        for (i = 0; i < args->target_count && i < limit; i++) {
            switch (LOCATION_SLOT(LOCATION_CARD(args->targets[i]).zone)) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                    SendCardToGraveyard(args->targets[i], CARD_DESTINATION_HAND, args->location);
                    break;
            }
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
