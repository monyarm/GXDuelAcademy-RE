#include "global.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void QueueAction(u16 action);
void QueueActionParam(u16 action, u16 param);
void RunCardCommand(void);
u16 RunFieldCommands(u32 timing, struct CardEffectArgs *trigger);
void AskMultiple(const char *question, const char *a, const char *b, const char *c);
void AskYesOrNoQuestion(const char *text);
s32 CanEnterBattlePhase(u32 player);
s32 RunBattlePhaseSteps(u32 player);
void SurrenderDuel(void);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

#define STATE     DUEL_FIELD->select.phase_state
#define IS_POOL() (SysState.duel_kind == DUEL_KIND_POOL)

/* the player's Main Phases with the Battle Phase between them; 1 when the player ends the turn */
s32 RunMainAndBattlePhases(void) {
    switch (STATE) {
        case 0:
            QueueAction(ACTION_ENTER_MAIN_PHASE_1);
            STATE++;
            return 0;
        /* the player is done with the Main Phase */
        case 10:
            if (CanEnterBattlePhase(0) && !Duelist[0].skip_battle) {
                const char *end = str_end_turn;

                if (IS_POOL()) end = str_surrender_2;
                AskMultiple(str_will_you_end_the_main_phase, str_enter_battle_phase, end,
                            str_continue_main_phase);
                STATE = 20;
            } else {
                if (IS_POOL()) AskYesOrNoQuestion(str_will_you_surrender);
                else AskYesOrNoQuestion(str_will_you_end_your_turn);
                STATE++;
            }
            return 0;
        case 11:
            if (PromptState.answer) {
                if (IS_POOL()) {
                    SurrenderDuel();
                    STATE = 1;
                    return 0;
                }
                TriggerCardEffectEvent(1, MAIN_PHASE_END, 0);
                STATE++;
                return 0;
            }
            STATE = 1;
            return 0;
        case 12:
            if (Duelist[0].skip_battle) QueueActionParam(ACTION_SKIP_BATTLE, 0);
            return 1;
        case 20:
            switch (PromptState.answer) {
                case 0:
                    DUEL_FIELD->select.skip_main_phase_2 = 0;
                    DUEL_FIELD->select.phase_step = 0;
                    STATE++;
                    TriggerCardEffectEvent(1, MAIN_PHASE_END, 0);
                    return 0;
                case 1:
                    if (IS_POOL()) SurrenderDuel();
                    TriggerCardEffectEvent(1, MAIN_PHASE_END, 0);
                    STATE = 12;
                    return 0;
                default:
                    STATE = 1;
                    return 0;
            }
        case 21:
            if (RunBattlePhaseSteps(0)) {
                if (DUEL_FIELD->select.skip_main_phase_2) return 1;
                STATE = 1;
            }
            return 0;
        default:
            if (DUEL_FIELD->select.command_running) {
                RunCardCommand();
                return 0;
            }
            switch (RunFieldCommands(TIMING_UNK_0 | TIMING_FREE, NULL)) {
                case 2:
                    DUEL_FIELD->select.command_running = 1;
                    DUEL_FIELD->select.command_step = 0;
                    DUEL_FIELD->select.summon_cost_step = 0;
                    DUEL_FIELD->select.summon_cost_paid = 0;
                    return 0;
                case 1:
                    STATE = 10;
                    return 0;
            }
            return 0;
    }
}
