#include "global.h"
#include "game/link_duel.h"
#include "structs/CardEffectArgs.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

const char *GetCardName(u32 location);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
void DescribeEvent(struct CardEffectArgs *event, char *out);
void AskYesOrNoQuestion(const char *question);
void AskQuestion(const char *question);
s32 QueueDuelCommandNoArgs(u16 command);
u16 RunFieldCommands(enum CommandTiming timing, struct CardEffectArgs *trigger);
void RunResponseCommand(void);

#define TARGET_CARD LOCATION_CARD(EffectContext.respond_to[1].location).card

/* asks whether the player answers what the other did, and with which card; 1 when that is done */
s32 PromptChainResponse(void) {
    char question[256];
    u16 result;

    switch (EffectContext.prompt_step) {
        case 0:
            if (EffectContext.prompt_in_chain) {
                if (CARD_STATS_IS_MONSTER(card_stats[TARGET_CARD]))
                    ReplaceStringInTemplate2(question, str_the_effect_of_5_s_7_has_activated_will_y,
                                             GetCardName(EffectContext.respond_to[1].location));
                else
                    ReplaceStringInTemplate2(question, str_5_s_7_has_activated_will_you_chain,
                                             GetCardName(EffectContext.respond_to[1].location));
            } else {
                DescribeEvent(&EffectContext.respond_to[0], question);
            }
            AskYesOrNoQuestion(question);
            EffectContext.prompt_step++;
            return 0;
        case 1:
            if (PromptState.answer == 0) {
                QueueDuelCommandNoArgs(DUEL_COMMAND_RESPONSE_DONE);
                return 1;
            }
            if (EffectContext.prompt_in_chain) AskQuestion(str_select_spell_trap_card_to_chain_and_acti);
            else AskQuestion(str_select_spell_trap_card_to_activate);
            EffectContext.prompt_step++;
            return 0;
        case 2:
            if (EffectContext.prompt_in_chain)
                result = RunFieldCommands(TIMING_IN_CHAIN | TIMING_UNK_0, &EffectContext.respond_to[1]);
            else result = RunFieldCommands(TIMING_AFTER_EVENT | TIMING_UNK_0, &EffectContext.respond_to[0]);
            switch (result) {
                case 2:
                    DUEL_FIELD->select.command_running = 1;
                    DUEL_FIELD->select.command_step = 0;
                    DUEL_FIELD->select.summon_cost_step = 0;
                    DUEL_FIELD->select.summon_cost_paid = 0;
                    EffectContext.prompt_step++;
                    switch (DuelState.command) {
                        case COMMAND_ACTIVATE:
                            if (EffectContext.prompt_in_chain) QueueAction(ACTION_SHOW_CHAIN);
                            break;
                    }
                    return 0;
                case 1:
                    EffectContext.prompt_step -= 2;
                    return 0;
            }
            return 0;
        case 3:
        case 7:
            if (DUEL_FIELD->select.command_running) {
                RunResponseCommand();
                return 0;
            }
            break;
    }
    return 1;
}
