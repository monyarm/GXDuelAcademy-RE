#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectCathedralOfNobles(struct CardEffectArgs *args)
{
    if (args->origin == ORIGIN_FACE_UP)
        if (!args->negated) {
            switch (EffectContext.handler_step) {
                case EFFECT_HANDLER_STEP_START:
                    AskQuestion(str_select_monster_in_the_list_to_special_su_3);
                    return EFFECT_HANDLER_STEP_127;
                case EFFECT_HANDLER_STEP_127:
                    FusionSummonDialogue(args->player, 18,
                                         card_number_to_id[LOCATION_CARD(args->location).card], 0);
                    return EFFECT_HANDLER_STEP_126;
                case EFFECT_HANDLER_STEP_126:
                    RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
                    return EFFECT_HANDLER_STEP_125;
                case EFFECT_HANDLER_STEP_125:
                    QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
                    return EFFECT_HANDLER_STEP_100;
            }
        }
    return 0;
}
