#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCut5435(struct CardEffectArgs *args)
{
    char text[256];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionCut5435(args, 0)) return EFFECT_HANDLER_STEP_DONE;
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_special_summon_f,
                                         type_name_zombie);
                ASK_FOR_HAND_CARD(text, EFFECT_HANDLER_STEP_127);
            default:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
