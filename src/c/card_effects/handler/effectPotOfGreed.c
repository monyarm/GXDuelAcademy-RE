#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

enum EffectHandlerStep EffectPotOfGreed(struct CardEffectArgs *args)
{
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                DrawCards(args->player, 2);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (HasCardsInZones(CARD_SPIRIT_OF_THE_POT_OF_GREED, LOCATION_NONE, PLAYER_MASK_BOTH,
                                    ZONE_MASK_MONSTER, STATE_FACE_UP | STATE_ATTACK, 1)) {
                    if (args->player) {
                        if (Duelist[1].deck_count > 3u) PromptState.answer = 1;
                        else PromptState.answer = 0;
                    } else {
                        AskYesOrNoQuestion(str_will_you_draw_again);
                    }
                    return EFFECT_HANDLER_STEP_126;
                }
                break;
            case EFFECT_HANDLER_STEP_126:
                if (PromptState.answer) DrawCards(args->player, 1);
                break;
        }
    }
    return 0;
}
