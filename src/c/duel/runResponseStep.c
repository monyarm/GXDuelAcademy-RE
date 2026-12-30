#include "global.h"
#include "card_types.h"
#include "game/action.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

s32 HasCardThatCanRespond(struct CardEffectArgs *link, s32 player, u16 chained);
s32 RunAiTrapResponse(struct CardEffectArgs *args, u16 kind);
s32 AiNegatesEffect(struct CardEffectArgs *args);
u16 RunFieldCommands(u32 timing, struct CardEffectArgs *trigger);
void QueueDuelCommand(u16 command, const void *data, u32 size);
void RunCardCommand(void);
void DescribeEvent(struct CardEffectArgs *event, char *out);
void AskQuestion(const char *question);
void AskYesOrNoQuestion(const char *question);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *name);
const char *GetCardName(u32 location);
void QueueAction(u32 action);

#define STEP      EffectContext.respond_step
#define THE_EVENT EffectContext.respond_to[0]
#define THE_LINK  EffectContext.respond_to[1]
/* the first duelist does not respond */
#define ASK_OTHER_PLAYER()                       \
    {                                            \
        STEP = SECOND_RESPONSE(RESPONSE_LOOK);   \
        THE_EVENT.player = 1 - THE_EVENT.player; \
        return 0;                                \
    }

/* a step of asking the duelists, one after the other, whether they respond: 1 when nobody does */
u16 RunResponseStep(u16 in_chain) {
    char text[0x200];
    s32 other;

    switch (STEP) {
        case RESPONSE_AFTER_SUMMON:
            if (MonsterRecord.active) return 0;
            STEP = RESPONSE_LOOK;
            return 0;
        case RESPONSE_LOOK:
        case SECOND_RESPONSE(RESPONSE_LOOK):
            if (in_chain) {
                if (HasCardThatCanRespond(&THE_LINK, THE_EVENT.player, 1)) {
                    STEP++;
                    return 0;
                }
            } else {
                if (HasCardThatCanRespond(&THE_EVENT, THE_EVENT.player, 0)) {
                    STEP++;
                    return 0;
                }
            }
            other = 1;
            if (STEP == RESPONSE_LOOK) {
                switch (THE_EVENT.event) {
                    case MAIN_PHASE_END:
                    case BATTLE_PHASE_END:
                        if (THE_EVENT.player) other = in_chain != 0;
                }
                if (other) ASK_OTHER_PLAYER();
            }
            THE_EVENT.event = 0;
            return 1;
        case RESPONSE_ASK:
        case SECOND_RESPONSE(RESPONSE_ASK):
            if (THE_EVENT.player) {
                if (SysState.duel_linked) STEP += RESPONSE_SEND - RESPONSE_ASK;
                else STEP += RESPONSE_AI - RESPONSE_ASK;
                return 0;
            }
            if (in_chain) {
                if (CARD_STATS_RACE(card_stats[LOCATION_CARD(THE_LINK.location).card]) <= TYPE_REPTILE)
                    ReplaceStringInTemplate2(text, str_the_effect_of_5_s_7_has_activated_will_y,
                                             GetCardName(THE_LINK.location));
                else
                    ReplaceStringInTemplate2(text, str_5_s_7_has_activated_will_you_chain,
                                             GetCardName(THE_LINK.location));
            } else DescribeEvent(&THE_EVENT, text);
            AskYesOrNoQuestion(text);
            STEP++;
            return 0;
        case RESPONSE_ANSWER:
        case SECOND_RESPONSE(RESPONSE_ANSWER):
            if (!PromptState.answer) {
                s32 ask = 1;
                if (STEP == RESPONSE_ANSWER) {
                    if (THE_EVENT.player) switch (THE_EVENT.event) {
                            case MAIN_PHASE_END:
                            case BATTLE_PHASE_END:
                                ask = 0;
                        }
                    if (ask) ASK_OTHER_PLAYER();
                }
                break;
            }
            AskQuestion(str_select_spell_trap_card_to_activate);
            STEP++;
            return 0;
        case RESPONSE_CHOOSE_CARD:
        case SECOND_RESPONSE(RESPONSE_CHOOSE_CARD):
            switch (in_chain ? RunFieldCommands(TIMING_UNK_0 | TIMING_IN_CHAIN, &THE_LINK)
                             : RunFieldCommands(TIMING_UNK_0 | TIMING_AFTER_EVENT, &THE_EVENT)) {
                case FIELD_COMMANDS_CHOSEN:
                    START_CARD_COMMAND();
                    STEP++;
                    if ((u8)DuelState.command == COMMAND_ACTIVATE && in_chain) QueueAction(ACTION_SHOW_CHAIN);
                    return 0;
                case FIELD_COMMANDS_LEFT:
                    STEP -= RESPONSE_CHOOSE_CARD - RESPONSE_ASK;
                    return 0;
            }
            return 0;
        case RESPONSE_RUN_COMMAND:
        case SECOND_RESPONSE(RESPONSE_RUN_COMMAND):
            if (DUEL_FIELD->select.command_running) RunCardCommand();
            else STEP++;
            return 0;
        case RESPONSE_OVER:
        case SECOND_RESPONSE(RESPONSE_OVER):
            THE_EVENT.event = 0;
            return 1;
        case RESPONSE_SEND:
        case SECOND_RESPONSE(RESPONSE_SEND):
            if (in_chain)
                QueueDuelCommand(DUEL_COMMAND_ASK_CHAIN_RESPONSE, &THE_LINK, sizeof(struct CardEffectArgs));
            else QueueDuelCommand(DUEL_COMMAND_ASK_RESPONSE, &THE_EVENT, sizeof(struct CardEffectArgs));
            DuelEngine.response_done = 0;
            STEP++;
            return 0;
        case RESPONSE_WAIT:
        case SECOND_RESPONSE(RESPONSE_WAIT):
            if (!DuelEngine.response_done) return 0;
            if (STEP == RESPONSE_WAIT) ASK_OTHER_PLAYER();
            THE_EVENT.event = 0;
            return 1;
        case RESPONSE_AI:
        case SECOND_RESPONSE(RESPONSE_AI):
            if (in_chain) {
                if (AiNegatesEffect(&THE_LINK)) {
                    THE_EVENT.event = 0;
                    return 1;
                }
            } else {
                if (RunAiTrapResponse(&THE_EVENT, 0)) {
                    THE_EVENT.event = 0;
                    return 1;
                }
            }
            if (STEP == RESPONSE_AI) ASK_OTHER_PLAYER();
            THE_EVENT.event = 0;
            return 1;
    }
    THE_EVENT.event = 0;
    return 1;
}
