#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/ActionQueue.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void AskYesOrNoQuestion(const char *question);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
u32 GetCardListLocation(u32 index);
const char *GetCardName(u32 location);
void InflictDamage(s32 player, s32 amount);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, enum SummonFlags flags);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);

/* destroyed in battle, this monster brings others of its name from the Deck */
enum EffectHandlerStep EffectSummonCopies(struct CardEffectArgs *args, u32 unused)
{
    char text[256];

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_GIANT_GERM:
                    InflictDamage(OPPONENT(args->player), 500);
                    break;
                case CARD_NIMBLE_MOMONGA:
                    GainLifePoints(args->player, 1000);
                    break;
            }
            return EFFECT_HANDLER_STEP_127;
        case EFFECT_HANDLER_STEP_127:
            if (!CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                       0))
                return EFFECT_HANDLER_STEP_DONE;
            if (!CountEmptyFieldSlots(args->player)) return EFFECT_HANDLER_STEP_DONE;
            if (!ConditionCanActivate(args, unused)) return EFFECT_HANDLER_STEP_DONE;
            if (args->player == 1) {
                PromptState.answer = 1;
                return EFFECT_HANDLER_STEP_126;
            }
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_GIANT_GERM:
                    ReplaceStringInTemplate2(text, str_will_you_special_summon_5_s_7_to_the_fie,
                                             GetCardName(args->location));
                    break;
                case CARD_NIMBLE_MOMONGA:
                case CARD_BUBONIC_VERMIN:
                    ReplaceStringInTemplate2(text, str_will_you_set_5_s_7_on_the_field,
                                             GetCardName(args->location));
                    break;
                case CARD_TROOP_DRAGON:
                    if (!ConditionCanActivate(args, unused)) return EFFECT_HANDLER_STEP_DONE;
                    PromptState.answer = 1;
                    return EFFECT_HANDLER_STEP_126;
            }
            AskYesOrNoQuestion(text);
            return EFFECT_HANDLER_STEP_126;
        case EFFECT_HANDLER_STEP_126:
            if (PromptState.answer) return EFFECT_HANDLER_STEP_125;
            break;
        case EFFECT_HANDLER_STEP_125:
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_GIANT_GERM:
                    RecordSpecialSummon(args->player, GetCardListLocation(0), 0, 1, 0);
                    break;
                case CARD_NIMBLE_MOMONGA:
                    RecordSpecialSummon(args->player, GetCardListLocation(0), 1, 0, 0);
                    break;
                case CARD_BUBONIC_VERMIN:
                    RecordSpecialSummon(args->player, GetCardListLocation(0), 1, 0, 0);
                    return EFFECT_HANDLER_STEP_10;
                case CARD_TROOP_DRAGON:
                    RecordSpecialSummonAskPosition(args->player, GetCardListLocation(0), 1, 0);
                    return EFFECT_HANDLER_STEP_10;
            }
            return EFFECT_HANDLER_STEP_127;
    }
    QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
    return EFFECT_HANDLER_STEP_DONE;
}
