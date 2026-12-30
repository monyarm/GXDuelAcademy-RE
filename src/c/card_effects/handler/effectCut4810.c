#include "global.h"
#include "audio_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void AskYesOrNoQuestion(const char *question);
s32 ConditionCut4810(struct CardEffectArgs *args, u32 target);

#define MOST_DRAGONS 2

/* a cut card (4810), probably The Flute of Summoning Dragon: summons up to two Dragons from the hand.
   No card uses it, and it never gets as far as the summon. */
enum EffectHandlerStep EffectCut4810(struct CardEffectArgs *args)
{
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            EffectContext.handler_counter = 0;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_127:
            if (CountEmptyFieldSlots(args->player) && ConditionCut4810(args, 0)) {
                char text[256];

                ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_monster_to,
                                         type_name_dragon);
                AskYesOrNoQuestion(text);
                return EFFECT_HANDLER_STEP_124;
            }
            break;
        case EFFECT_HANDLER_STEP_126:
            if (SysState.keys_pressed & KEY_B) {
                char text[256];

                ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_monster_to,
                                         type_name_dragon);
                AskYesOrNoQuestion(text);
                return EFFECT_HANDLER_STEP_124;
            }
            if (PickFieldLocation(PICK_HAND)) PlaySfx(SOUND_ERROR);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_125:
            if (++EffectContext.handler_counter == MOST_DRAGONS) break;
            if (CountEmptyFieldSlots(args->player)) {
                for (i = 0; i < Duelist[args->player].hand_count; i++) {
                    if (CARD_STATS_RACE(card_stats[LOCATION_CARD(Duelist[args->player].hand[i]).card]) ==
                        TYPE_DRAGON) {
                        AskYesOrNoQuestion(str_will_you_special_summon_another_monster);
                        return EFFECT_HANDLER_STEP_124;
                    }
                }
            }
            break;
        case EFFECT_HANDLER_STEP_124:
            if (PromptState.answer) {
                char text[256];

                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_special_summon_f,
                                         type_name_dragon);
                AskQuestion(text);
                return EFFECT_HANDLER_STEP_126;
            }
            break;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

/* nothing calls it */
s32 F_0803CEF4(struct CardEffectArgs *args) {
    if (args->negated) return 0;
    return 0;
}
