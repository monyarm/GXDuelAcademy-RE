#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);

/* nothing passes ORIGIN_UNK_5, so this never asks: the Standby Phase asks for the
   Tribute itself, from the upkeep in card.json */
enum EffectHandlerStep EffectTheUnfriendlyAmazon(struct CardEffectArgs *args)
{
    char text[256];
    s32 i;

    if (args->origin == ORIGIN_UNK_5 && args->event == STANDBY_PHASE) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                for (i = 0; i <= 4; i++) {
                    u8 location = DUEL_FIELD->select.field[args->player][i];

                    if (location != LOCATION_NONE && location != args->location &&
                        CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) {
                        if (args->player) {
                            PromptState.answer = 1;
                            return EFFECT_HANDLER_STEP_126;
                        }
                        ReplaceStringInTemplate2(text, str_will_you_offer_a_monster_on_your_field_t_2,
                                                 GetCardNameFromOrdId(LOCATION_CARD(args->location).card));
                        AskYesOrNoQuestion(text);
                        return EFFECT_HANDLER_STEP_127;
                    }
                }
                DestroyCard(args->player, args->location, args->location);
                break;
            case EFFECT_HANDLER_STEP_127:
                if (!PromptState.answer) {
                    DestroyCard(args->player, args->location, args->location);
                    return EFFECT_HANDLER_STEP_DONE;
                }
                RequestTribute(args->player, args->location, TRIBUTE_FOR_EFFECT, args->location);
                return EFFECT_HANDLER_STEP_126;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
