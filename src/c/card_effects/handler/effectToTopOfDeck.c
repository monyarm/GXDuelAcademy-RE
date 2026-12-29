#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

u16 TestCardFlagAt(u8 location, enum CardFlag flag);
enum EffectHandlerStep EffectToTopOfDeck(struct CardEffectArgs *args)
{
    if (!args->negated && args->target_count == 1 && CallCanTarget(args, args->targets[0])) {
        CleanupCardActions();
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_A_FEATHER_OF_THE_PHOENIX:
            case CARD_BACK_TO_SQUARE_ONE:
#if REGION_JP
            case CARD_PHOENIX_WING_WIND_BLAST:
#endif
                SendCardToGraveyard(args->targets[0], CARD_MOVE_BY(args->player) | CARD_DESTINATION_DECK_TOP,
                                    args->location);
                break;
#if !REGION_JP
            case CARD_PHOENIX_WING_WIND_BLAST:
                if (!TestCardFlagAt(args->targets[0], CARD_FLAG_IN_CHAIN))
                    SendCardToGraveyard(args->targets[0],
                                        CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_DECK_TOP,
                                        args->location);
                break;
#endif
            case CARD_SPIRITUAL_WIND_ART_MIYABI:
                if (REGION_JP || !TestCardFlagAt(args->targets[0], CARD_FLAG_IN_CHAIN))
                    SendCardToGraveyard(args->targets[0],
                                        CARD_MOVE_BY(args->player & 1) | CARD_DESTINATION_DECK_BOTTOM,
                                        args->location);
                break;
        }
        ProcessCardActions();
    }
    return EFFECT_HANDLER_STEP_DONE;
}
