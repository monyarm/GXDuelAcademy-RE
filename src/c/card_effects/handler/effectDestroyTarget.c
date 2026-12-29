#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectDestroyTarget(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1) {
        u8 location = args->targets[0];
        s32 zone = LOCATION_SLOT(LOCATION_U8_CARD(location).zone);
        if (CallCanTarget(args, location)) {
            switch (zone) {
                case ZONE_MONSTER:
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                        case CARD_TRIBUTE_TO_THE_DOOMED:
                        case CARD_THOUSAND_KNIVES:
                            if (RevealCut4764(location)) return EFFECT_HANDLER_STEP_DONE;
                    }
                    DestroyCard(args->player, location, args->location);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
