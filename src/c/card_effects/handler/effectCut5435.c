#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelCard.h"
#include "structs/EffectContext.h"

/* the type name "Zombie" of the race name run, which has no labels of its own */
#ifdef REGION_JP
#define STR_ZOMBIE (str_select_5_s_7_monster_to_special_summon_f + 0x3AB2)
#else
#define STR_ZOMBIE (str_select_5_s_7_monster_to_special_summon_f + 0x3942)
#endif

s32 EffectCut5435(struct CardEffectArgs *args) {
    char text[256];
    if (!args->negated) {
        switch (EffectContext.handler_step) {
            case EFFECT_HANDLER_STEP_START:
                if (!ConditionCut5435(args, 0)) return 0;
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_special_summon_f, STR_ZOMBIE);
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_127;
            case EFFECT_HANDLER_STEP_127:
                if (PickFieldLocation(PICK_HAND)) PlaySfx(3);
                return EFFECT_HANDLER_STEP_127;
            default:
                QueueActionParams(PLAYER_ACTION(args->player, ACTION_CLEAR_CARD_FLAG), args->location,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
        }
    }
    return 0;
}
