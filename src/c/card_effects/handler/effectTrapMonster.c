#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

void MoveCardToHand(u32, u32, u32);
enum EffectHandlerStep EffectTrapMonster(struct CardEffectArgs *args, u32 target)
{
    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (!ConditionOnSummon(args, target)) return 5;
            if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return 0;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_EMBODIMENT_OF_APOPHIS:
                    RecordSpecialSummonAskPosition(args->player, args->location, 1, 4);
                    return EFFECT_HANDLER_STEP_10;
                case CARD_METAL_REFLECT_SLIME:
                case CARD_ORD_5935:
                case CARD_RED_GADGET_STRONGHOLD:
                    RecordSpecialSummon(args->player, args->location, 1, 1, 4);
                    return EFFECT_HANDLER_STEP_10;
            }
        case 5:
            if (card_number_to_id[LOCATION_CARD(args->location).card] == CARD_RED_GADGET_STRONGHOLD)
                DestroyCard(args->player, args->location, args->location);
            break;
    }
    return 0;
}
